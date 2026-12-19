using Microsoft.EntityFrameworkCore;
using MolBhav.Application.Abstractions.HomeBanners;
using MolBhav.Domain.HomeBanners;

namespace MolBhav.Infrastructure.Persistence.Repositories.HomeBanners;

internal sealed class HomeBannerRepository(MolBhavDbContext dbContext)
    : Repository<HomeBanner, Guid>(dbContext), IHomeBannerRepository
{
    public async Task<IReadOnlyList<HomeBannerRow>> ListAsync(bool activeOnly, CancellationToken cancellationToken = default)
    {
        var query = Set.AsNoTracking();
        if (activeOnly)
        {
            query = query.Where(b => b.IsActive);
        }

        // The picture column is left out: a list should not drag every image out of the database.
        return await query
            .OrderBy(b => b.SortOrder)
            .ThenBy(b => b.CreatedAtUtc)
            .Select(b => new HomeBannerRow(
                b.Id,
                b.Title,
                b.Kind,
                b.LinkUrl,
                b.SortOrder,
                b.IsActive,
                b.AspectRatio,
                b.UpdatedAtUtc ?? b.CreatedAtUtc))
            .ToListAsync(cancellationToken);
    }

    public Task<HomeBannerImage?> GetImageAsync(Guid id, CancellationToken cancellationToken = default) =>
        Set.AsNoTracking()
            .Where(b => b.Id == id)
            .Select(b => new HomeBannerImage(b.Image, b.ContentType, b.UpdatedAtUtc ?? b.CreatedAtUtc))
            .FirstOrDefaultAsync(cancellationToken);

    public async Task<IReadOnlyList<HomeBanner>> GetAllAsync(CancellationToken cancellationToken = default) =>
        await Set.ToListAsync(cancellationToken);

    public async Task<string> GetAspectRatioAsync(CancellationToken cancellationToken = default) =>
        await Set.AsNoTracking()
            .OrderBy(b => b.CreatedAtUtc)
            .Select(b => b.AspectRatio)
            .FirstOrDefaultAsync(cancellationToken)
        ?? HomeBanner.DefaultAspectRatio;
}
