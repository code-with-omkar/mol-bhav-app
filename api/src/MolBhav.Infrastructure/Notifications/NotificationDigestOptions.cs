using System.Globalization;

namespace MolBhav.Infrastructure.Notifications;

/// <summary>When the daily alert digest goes out (<c>NotificationDigest</c> section). Set after the opportunity scan
/// (<c>Opportunities:DailyRunTimeIst</c>) so its deals are in the same push.</summary>
public sealed class NotificationDigestOptions
{
    public const string SectionName = "NotificationDigest";

    public bool Enabled { get; set; } = true;

    /// <summary>Earliest time of day (IST, HH:mm) the digest runs.</summary>
    public string DailyRunTimeIst { get; set; } = "10:00";

    public int PollMinutes { get; set; } = 15;

    public bool TryGetRunTime(out TimeOnly runAt) =>
        TimeOnly.TryParseExact(DailyRunTimeIst, "HH:mm", CultureInfo.InvariantCulture, DateTimeStyles.None, out runAt);
}
