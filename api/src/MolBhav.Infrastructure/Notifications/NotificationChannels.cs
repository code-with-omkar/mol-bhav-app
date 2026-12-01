using MolBhav.Application.Abstractions.Notifications;

namespace MolBhav.Infrastructure.Notifications;

internal sealed class NotificationChannels(bool whatsAppAvailable) : INotificationChannels
{
    public bool WhatsAppAvailable { get; } = whatsAppAvailable;
}
