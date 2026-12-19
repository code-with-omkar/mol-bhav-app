namespace MolBhav.Application.Abstractions.Notifications;

/// <summary>Which optional channels this server can actually send on. WhatsApp is available only when its sender
/// has credentials; without them nothing is queued on it, so no message is recorded as sent that never left.</summary>
public interface INotificationChannels
{
    bool WhatsAppAvailable { get; }
}
