using MolBhav.Domain.Common.Abstractions;
using MolBhav.Domain.Common.Primitives;
using MolBhav.Domain.Common.Results;

namespace MolBhav.Domain.HomeBanners;

/// <summary>What a banner is: a paid advertisement (shown with a "Sponsored" tag) or an information post.</summary>
public enum HomeBannerKind
{
    Ad = 0,
    Info = 1,
}

/// <summary>
/// One picture in the carousel at the top of the Home screen, uploaded by an admin. The picture itself is kept in the
/// database (small, one per banner) so it moves with the data. Every banner shares one shape (<see cref="AspectRatio"/>).
/// </summary>
public sealed class HomeBanner : AggregateRoot<Guid>, IAuditableEntity
{
    public const int MaxImageBytes = 1024 * 1024;
    public const int TitleMaxLength = 80;
    public const int LinkMaxLength = 500;
    public const string DefaultAspectRatio = "16:9";

    /// <summary>The shapes an admin can choose from, as width:height.</summary>
    public static readonly IReadOnlyList<string> AspectRatios = ["16:9", "3:1", "4:3", "1:1"];

    private static readonly string[] ContentTypes = ["image/jpeg", "image/png", "image/webp"];

    private HomeBanner(Guid id)
        : base(id)
    {
        Image = [];
        ContentType = string.Empty;
        AspectRatio = DefaultAspectRatio;
    }

    /// <summary>Required by EF Core for materialisation.</summary>
    private HomeBanner()
    {
        Image = [];
        ContentType = string.Empty;
        AspectRatio = DefaultAspectRatio;
    }

    public byte[] Image { get; private set; }

    public string ContentType { get; private set; }

    /// <summary>A note for admins to recognise the banner by; never shown to users.</summary>
    public string? Title { get; private set; }

    public HomeBannerKind Kind { get; private set; }

    /// <summary>An https address or an in-app path such as <c>/more/estimator</c>; null when tapping does nothing.</summary>
    public string? LinkUrl { get; private set; }

    public int SortOrder { get; private set; }

    public bool IsActive { get; private set; }

    public string AspectRatio { get; private set; }

    public DateTimeOffset CreatedAtUtc { get; private set; }

    public Guid? CreatedBy { get; private set; }

    public DateTimeOffset? UpdatedAtUtc { get; private set; }

    public Guid? UpdatedBy { get; private set; }

    public static Result<HomeBanner> Create(
        byte[] image,
        string? contentType,
        string? title,
        HomeBannerKind kind,
        string? linkUrl,
        int sortOrder,
        string aspectRatio)
    {
        var banner = new HomeBanner(Guid.CreateVersion7());
        var picture = banner.SetImage(image, contentType);
        if (picture.IsFailure)
        {
            return picture.Error;
        }

        var ratio = banner.SetAspectRatio(aspectRatio);
        if (ratio.IsFailure)
        {
            return ratio.Error;
        }

        var details = banner.Update(title, kind, linkUrl, sortOrder, isActive: true);
        return details.IsFailure ? details.Error : banner;
    }

    public Result Update(string? title, HomeBannerKind kind, string? linkUrl, int sortOrder, bool isActive)
    {
        if (!Enum.IsDefined(kind))
        {
            return Error.Validation("HomeBanner.KindInvalid", "Unknown banner type.");
        }

        var name = title?.Trim();
        if (name is { Length: > TitleMaxLength })
        {
            return Error.Validation("HomeBanner.TitleTooLong", $"The title can be at most {TitleMaxLength} characters.");
        }

        var link = linkUrl?.Trim();
        if (!string.IsNullOrEmpty(link) && !IsValidLink(link))
        {
            return Error.Validation("HomeBanner.LinkInvalid", "The link must start with https:// or be an app screen such as /more/estimator.");
        }

        Title = string.IsNullOrEmpty(name) ? null : name;
        Kind = kind;
        LinkUrl = string.IsNullOrEmpty(link) ? null : link;
        SortOrder = sortOrder;
        IsActive = isActive;
        return Result.Success();
    }

    public Result SetImage(byte[] image, string? contentType)
    {
        ArgumentNullException.ThrowIfNull(image);
        if (image.Length == 0)
        {
            return Error.Validation("HomeBanner.ImageRequired", "Choose a picture for the banner.");
        }

        if (image.Length > MaxImageBytes)
        {
            return Error.Validation("HomeBanner.ImageTooLarge", "The picture can be at most 1 MB.");
        }

        var type = contentType?.Trim().ToLowerInvariant();
        if (type is null || !ContentTypes.Contains(type))
        {
            return Error.Validation("HomeBanner.ImageType", "Use a JPG, PNG or WebP picture.");
        }

        Image = image;
        ContentType = type;
        return Result.Success();
    }

    public Result SetAspectRatio(string? ratio)
    {
        if (ratio is null || !AspectRatios.Contains(ratio))
        {
            return Error.Validation("HomeBanner.RatioInvalid", "Choose one of the listed banner shapes.");
        }

        AspectRatio = ratio;
        return Result.Success();
    }

    private static bool IsValidLink(string link) =>
        link.Length <= LinkMaxLength
        && (link.StartsWith('/') && !link.StartsWith("//", StringComparison.Ordinal)
            || Uri.TryCreate(link, UriKind.Absolute, out var uri) && uri.Scheme == Uri.UriSchemeHttps);
}
