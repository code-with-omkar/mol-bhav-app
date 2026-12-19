using MolBhav.Application.Abstractions.Audit;
using MolBhav.Application.Abstractions.HomeBanners;
using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Application.Features.Catalog.Models;
using MolBhav.Domain.Common.Results;
using MolBhav.Domain.HomeBanners;

namespace MolBhav.Application.Features.HomeBanners;

/// <summary>Adds a banner to Home in its own shape (<c>16:9</c>, <c>3:1</c>, <c>4:3</c> or <c>1:1</c>); banners of one shape share a row.</summary>
public sealed record CreateHomeBannerCommand(
    byte[] Image,
    string? ContentType,
    string? Title,
    HomeBannerKind Kind,
    string? LinkUrl,
    int SortOrder,
    string? AspectRatio) : ICommand<CreatedResponse>, IAuditedCommand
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
        var ratio = string.IsNullOrWhiteSpace(request.AspectRatio) ? HomeBanner.DefaultAspectRatio : request.AspectRatio;
        var created = HomeBanner.Create(request.Image, request.ContentType, request.Title, request.Kind, request.LinkUrl, request.SortOrder, ratio);
        if (created.IsFailure)
        {
            return created.Error;
        }

        banners.Add(created.Value);
        return new CreatedResponse(created.Value.Id);
    }
}

/// <summary>Changes a banner's type, link, order, shape or whether users see it. The picture stays. A null shape keeps the current one.</summary>
public sealed record UpdateHomeBannerCommand(Guid Id, string? Title, HomeBannerKind Kind, string? LinkUrl, int SortOrder, bool IsActive, string? AspectRatio = null)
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
        if (banner is null)
        {
            return HomeBannerErrors.NotFound;
        }

        var details = banner.Update(request.Title, request.Kind, request.LinkUrl, request.SortOrder, request.IsActive);
        if (details.IsFailure || request.AspectRatio is null)
        {
            return details;
        }

        return banner.SetAspectRatio(request.AspectRatio);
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

internal static class HomeBannerErrors
{
    public static readonly Error NotFound = Error.NotFound("HomeBanner.NotFound", "That banner no longer exists.");
}
