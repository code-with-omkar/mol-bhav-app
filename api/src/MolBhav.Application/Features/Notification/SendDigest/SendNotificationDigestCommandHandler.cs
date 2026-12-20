using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Application.Abstractions.Notifications;
using MolBhav.Domain.Common.Results;
using MolBhav.Domain.Notification;

namespace MolBhav.Application.Features.Notification.SendDigest;

/// <summary>One push per user instead of one per event. A user with a single saved item gets that item as it is;
/// with several, one summary ("2 price alerts · 3 deals") that leads with the newest item. The summary is not saved
/// (the inbox already lists every item); its outcome is copied onto each item it covers. Runs inside
/// <c>UnitOfWorkBehavior</c>, so all status changes commit together.</summary>
internal sealed class SendNotificationDigestCommandHandler(
    INotificationRepository notifications,
    INotificationSender sender,
    TimeProvider timeProvider) : ICommandHandler<SendNotificationDigestCommand, NotificationDigestResult>
{
    public async Task<Result<NotificationDigestResult>> Handle(
        SendNotificationDigestCommand request, CancellationToken cancellationToken)
    {
        var pending = await notifications.GetPendingAlertPushesAsync(cancellationToken);
        int users = 0, sent = 0, failed = 0;

        foreach (var group in pending.GroupBy(n => n.UserId))
        {
            users++;
            var items = group.ToList();
            var summary = items.Count == 1 ? null : CreateSummary(group.Key, items);

            if (summary is null)
            {
                // One item, or a summary that could not be built: send the newest item as it is.
                var lead = items[^1];
                await DispatchAsync.SendAndMarkAsync(lead, sender, timeProvider, cancellationToken);
                ApplyOutcome(lead, items);
            }
            else
            {
                await DispatchAsync.SendAndMarkAsync(summary, sender, timeProvider, cancellationToken);
                ApplyOutcome(summary, items);
            }

            if (items[0].Status == NotificationStatus.Sent)
            {
                sent++;
            }
            else
            {
                failed++;
            }
        }

        return Result.Success(new NotificationDigestResult(users, sent, failed));
    }

    private static NotificationMessage? CreateSummary(Guid userId, IReadOnlyList<NotificationMessage> items)
    {
        var (title, body) = Compose(items);
        var summary = NotificationMessage.Create(userId, NotificationChannel.Push, title, body);
        return summary.IsSuccess ? summary.Value : null;
    }

    private void ApplyOutcome(NotificationMessage outcome, IEnumerable<NotificationMessage> items)
    {
        foreach (var item in items.Where(i => !ReferenceEquals(i, outcome)))
        {
            if (outcome.Status == NotificationStatus.Sent)
            {
                item.MarkSent(timeProvider.GetUtcNow());
            }
            else
            {
                item.MarkFailed(outcome.FailureReason ?? "Sender reported failure.");
            }
        }
    }

    /// <summary>"MolBhav: 2 price alerts · 3 deals", with the newest price alert (else deal) as the body.</summary>
    internal static (string Title, string Body) Compose(IReadOnlyList<NotificationMessage> items)
    {
        var alerts = items.Where(i => i.Title == NotificationTitles.PriceAlert).ToList();
        var deals = items.Where(i => i.Title == NotificationTitles.BuyingOpportunity).ToList();

        var parts = new List<string>();
        if (alerts.Count > 0)
        {
            parts.Add($"{alerts.Count} price {(alerts.Count == 1 ? "alert" : "alerts")}");
        }

        if (deals.Count > 0)
        {
            parts.Add($"{deals.Count} {(deals.Count == 1 ? "deal" : "deals")}");
        }

        var lead = (alerts.Count > 0 ? alerts : deals)[^1];
        var more = items.Count - 1;
        var body = more == 0 ? lead.Body : $"{lead.Body} +{more} more in the app.";
        return ($"MolBhav: {string.Join(" · ", parts)}", body);
    }
}
