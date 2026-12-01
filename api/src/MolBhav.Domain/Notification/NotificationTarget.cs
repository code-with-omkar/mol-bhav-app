namespace MolBhav.Domain.Notification;

/// <summary>What the app should open when a push notification is tapped.</summary>
public sealed record NotificationTarget(Guid ProductId, Guid? MandiId);
