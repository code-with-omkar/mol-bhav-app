namespace MolBhav.Domain.Notification;

/// <summary>Titles of the alert-type push notifications. They are saved unsent and the daily digest folds them into
/// one push, recognising them by these titles.</summary>
public static class NotificationTitles
{
    public const string PriceAlert = "Price alert triggered";

    public const string BuyingOpportunity = "Buying opportunity";

    /// <summary>Sent at once when a requested report is ready; never part of the daily digest.</summary>
    public const string ReportReady = "Your report is ready";
}
