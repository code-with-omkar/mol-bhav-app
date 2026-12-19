using MolBhav.Application.Abstractions.HomeBanners;
using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Domain.Common.Results;
using MolBhav.Domain.HomeBanners;

namespace MolBhav.Application.Features.HomeBanners;

/// <param name="Id">The banner.</param>
/// <param name="Kind">Ad or Info; the app tags an ad as sponsored.</param>
/// <param name="ImagePath">The picture, relative to the API root (public, cacheable; changes whenever the picture does).</param>
/// <param name="LinkUrl">https address or in-app path opened on tap; null when there is none.</param>
/// <param name="Title">Admin note; only filled for admins.</param>
/// <param name="AspectRatio">This banner's shape as width:height, e.g. <c>16:9</c>; the app puts each shape on its own row.</param>
public sealed record HomeBannerItem(Guid Id, HomeBannerKind Kind, string ImagePath, string? LinkUrl, string? Title, int SortOrder, bool IsActive, string AspectRatio);

/// <param name="AspectRatio">The first banner's shape; kept for older app versions. Use each item's own shape.</param>
public sealed record HomeBannersResponse(string AspectRatio, IReadOnlyList<HomeBannerItem> Items);

public sealed record UpdateHomeBannerRequest(string? Title, HomeBannerKind Kind, string? LinkUrl, int SortOrder, bool IsActive, string? AspectRatio = null);

/// <summary>The carousel for users (active banners), or for admins (all banners, with their notes).</summary>
public sealed record GetHomeBannersQuery(bool ForAdmin = false) : IQuery<HomeBannersResponse>;

internal sealed class GetHomeBannersQueryHandler(IHomeBannerRepository banners)
    : IQueryHandler<GetHomeBannersQuery, HomeBannersResponse>
{
    public async Task<Result<HomeBannersResponse>> Handle(GetHomeBannersQuery request, CancellationToken cancellationToken)
    {
        var rows = await banners.ListAsync(activeOnly: !request.ForAdmin, cancellationToken);
        var items = rows
            .Select(r => new HomeBannerItem(
                r.Id,
                r.Kind,
                $"home-banners/{r.Id}/image?v={r.Version.UtcTicks}",
                r.LinkUrl,
                request.ForAdmin ? r.Title : null,
                r.SortOrder,
                r.IsActive,
                r.AspectRatio))
            .ToList();
        return new HomeBannersResponse(rows.Count > 0 ? rows[0].AspectRatio : HomeBanner.DefaultAspectRatio, items);
    }
}
