using MolBhav.Application.Abstractions.Audit;
using MolBhav.Application.Abstractions.HomeBanners;
using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Application.Features.Catalog.Models;
using MolBhav.Domain.Common.Results;
using MolBhav.Domain.HomeBanners;

namespace MolBhav.Application.Features.HomeBanners;

/// <summary>Adds a banner to the Home carousel; it takes the shape the other banners already share.</summary>
public sealed record CreateHomeBannerCommand(
    byte[] Image,
    string? ContentType,
    string? Title,
    HomeBannerKind Kind,
    string? LinkUrl,
    int SortOrder) : ICommand<CreatedResponse>, IAuditedCommand
{
    string IAuditedCommand.AuditAction => "HomeBanner.Create";

    string? IAuditedCommand.AuditTarget => Title;

    string IAuditedCommand.AuditSummary => $"Added a {Kind} banner to the Home carousel";
}

internal sealed class CreateHomeBannerCommandHandler(IHomeBannerRepository banners)
    : ICommandHandler<CreateHomeBannerCommand, CreatedResponse>
{
    public async Task<Result<CreatedResponse>> Handle(CreateHomeBannerCommand request, CancellationToken cancellationToken)
    {
        var ratio = await banners.GetAspectRatioAsync(cancellationToken);
        var created = HomeBanner.Create(request.Image, request.ContentType, request.Title, request.Kind, request.LinkUrl, request.SortOrder, ratio);
        if (created.IsFailure)
        {
            return created.Error;
        }

        banners.Add(created.Value);
        return new CreatedResponse(created.Value.Id);
    }
}

/// <summary>Changes a banner's type, link, order or whether users see it. The picture stays.</summary>
public sealed record UpdateHomeBannerCommand(Guid Id, string? Title, HomeBannerKind Kind, string? LinkUrl, int SortOrder, bool IsActive)
    : ICommand, IAuditedCommand
{
    string IAuditedCommand.AuditAction => "HomeBanner.Update";

    string? IAuditedCommand.AuditTarget => Id.ToString();

    string IAuditedCommand.AuditSummary => IsActive ? "Edited a Home banner" : "Hid a Home banner";
}

internal sealed class UpdateHomeBannerCommandHandler(IHomeBannerRepository banners) : ICommandHandler<UpdateHomeBannerCommand>
{
    public async Task<Result> Handle(UpdateHomeBannerCommand request, CancellationToken cancellationToken)
    {
        var banner = await banners.GetByIdAsync(request.Id, cancellationToken);
        return banner is null
            ? HomeBannerErrors.NotFound
            : banner.Update(request.Title, request.Kind, request.LinkUrl, request.SortOrder, request.IsActive);
    }
}

public sealed record DeleteHomeBannerCommand(Guid Id) : ICommand, IAuditedCommand
{
    string IAuditedCommand.AuditAction => "HomeBanner.Delete";

    string? IAuditedCommand.AuditTarget => Id.ToString();

    string IAuditedCommand.AuditSummary => "Removed a Home banner";
}

internal sealed class DeleteHomeBannerCommandHandler(IHomeBannerRepository banners) : ICommandHandler<DeleteHomeBannerCommand>
{
    public async Task<Result> Handle(DeleteHomeBannerCommand request, CancellationToken cancellationToken)
    {
        var banner = await banners.GetByIdAsync(request.Id, cancellationToken);
        if (banner is null)
        {
            return HomeBannerErrors.NotFound;
        }

        banners.Remove(banner);
        return Result.Success();
    }
}

/// <summary>Sets the one shape every banner in the carousel uses.</summary>
public sealed record SetHomeBannerRatioCommand(string? AspectRatio) : ICommand, IAuditedCommand
{
    string IAuditedCommand.AuditAction => "HomeBanner.SetRatio";

    string? IAuditedCommand.AuditTarget => AspectRatio;

    string IAuditedCommand.AuditSummary => $"Set the Home banner shape to {AspectRatio}";
}

internal sealed class SetHomeBannerRatioCommandHandler(IHomeBannerRepository banners) : ICommandHandler<SetHomeBannerRatioCommand>
{
    public async Task<Result> Handle(SetHomeBannerRatioCommand request, CancellationToken cancellationToken)
    {
        foreach (var banner in await banners.GetAllAsync(cancellationToken))
        {
            var result = banner.SetAspectRatio(request.AspectRatio);
            if (result.IsFailure)
            {
                return result;
            }
        }

        // With no banner yet there is nothing to store the shape on; reject an unknown one all the same.
        return request.AspectRatio is not null && HomeBanner.AspectRatios.Contains(request.AspectRatio)
            ? Result.Success()
            : Error.Validation("HomeBanner.RatioInvalid", "Choose one of the listed banner shapes.");
    }
}

internal static class HomeBannerErrors
{
    public static readonly Error NotFound = Error.NotFound("HomeBanner.NotFound", "That banner no longer exists.");
}
