using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using MolBhav.Domain.HomeBanners;

namespace MolBhav.Infrastructure.Persistence.Configurations.HomeBanners;

internal sealed class HomeBannerConfiguration : IEntityTypeConfiguration<HomeBanner>
{
    public const string TableName = "home_banners";

    public void Configure(EntityTypeBuilder<HomeBanner> builder)
    {
        builder.ToTable(TableName, Schemas.Platform);

        builder.ConfigureAggregateRoot()
            .ConfigureAuditing();

        builder.Property(b => b.Image).IsRequired();
        builder.Property(b => b.ContentType).IsRequired().HasMaxLength(40);
        builder.Property(b => b.Title).HasMaxLength(HomeBanner.TitleMaxLength);
        builder.Property(b => b.Kind).IsRequired();
        builder.Property(b => b.LinkUrl).HasMaxLength(HomeBanner.LinkMaxLength);
        builder.Property(b => b.SortOrder).IsRequired();
        builder.Property(b => b.IsActive).IsRequired();
        builder.Property(b => b.AspectRatio).IsRequired().HasMaxLength(8);
    }
}
