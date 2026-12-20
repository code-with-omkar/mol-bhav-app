using MolBhav.Domain.Notification;

namespace MolBhav.Application.Features.Notification;

/// <summary>The channels a user wants alerts on (price alerts and market opportunities share the same switch).
/// Alerts go out by push only: WhatsApp and SMS charge per message, push is free. The WhatsApp switches stay in the
/// preferences for later, but nothing reads them here.</summary>
internal static class AlertChannels
{
    public static IReadOnlyList<NotificationChannel> For(NotificationPreferences? prefs) =>
        prefs?.AlertPushEnabled ?? true ? [NotificationChannel.Push] : [];
}
