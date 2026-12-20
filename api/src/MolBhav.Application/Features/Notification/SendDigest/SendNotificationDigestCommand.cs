using MolBhav.Application.Abstractions.Messaging;

namespace MolBhav.Application.Features.Notification.SendDigest;

/// <summary>Sends each user one push that sums up their saved, still-unsent price alerts and buying opportunities.</summary>
public sealed record SendNotificationDigestCommand : ICommand<NotificationDigestResult>;

public sealed record NotificationDigestResult(int Users, int Sent, int Failed);
