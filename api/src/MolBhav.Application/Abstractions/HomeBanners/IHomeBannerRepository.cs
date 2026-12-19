using MolBhav.Application.Abstractions.Data;
using MolBhav.Domain.HomeBanners;

namespace MolBhav.Application.Abstractions.HomeBanners;

/// <summary>A banner without its picture, as listed to the app and to admins.</summary>
public sealed record HomeBannerRow(
    Guid Id,
    string? Title,
    HomeBannerKind Kind,
    string? LinkUrl,
    int SortOrder,
    bool IsActive,
    string AspectRatio,
    DateTimeOffset Version);

/// <summary>A picture ready to send, with the time it last changed (for caching).</summary>
public sealed record HomeBannerImage(byte[] Data, string ContentType, DateTimeOffset Version);

public interface IHomeBannerRepository : IRepository<HomeBanner, Guid>
{
    /// <summary>Banners in display order; only the ones users see when <paramref name="activeOnly"/>.</summary>
    Task<IReadOnlyList<HomeBannerRow>> ListAsync(bool activeOnly, CancellationToken cancellationToken = default);

    Task<HomeBannerImage?> GetImageAsync(Guid id, CancellationToken cancellationToken = default);
}
