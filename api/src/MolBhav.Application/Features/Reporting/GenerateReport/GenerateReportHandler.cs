using MolBhav.Application.Abstractions.Data;
using MolBhav.Application.Abstractions.Events;
using MolBhav.Application.Abstractions.Notifications;
using MolBhav.Application.Abstractions.Reporting;
using MolBhav.Application.Features.Notification;
using MolBhav.Domain.Notification;
using MolBhav.Domain.Reporting;
using MolBhav.Domain.Reporting.Events;

namespace MolBhav.Application.Features.Reporting.GenerateReport;

/// <summary>Reacts to a report request by calling <see cref="IReportGenerator"/> and persisting the outcome. Runs
/// outside <c>UnitOfWorkBehavior</c> (dispatched from the outbox, not through MediatR), so it commits its own unit of work.</summary>
internal sealed class GenerateReportHandler(
    IReportRepository reports,
    IReportGenerator generator,
    INotificationRepository notifications,
    INotificationPreferencesRepository preferences,
    INotificationSender sender,
    IUnitOfWork unitOfWork,
    TimeProvider timeProvider) : IDomainEventHandler<ReportRequestedDomainEvent>
{
    public async Task HandleAsync(ReportRequestedDomainEvent domainEvent, CancellationToken cancellationToken)
    {
        var report = await reports.GetByIdAsync(domainEvent.ReportId, cancellationToken);
        if (report is null)
        {
            return;
        }

        var outcome = await generator.GenerateAsync(
            new ReportGenerationRequest(
                domainEvent.ReportId, domainEvent.UserId, domainEvent.ReportType, domainEvent.Format, domainEvent.ParametersJson),
            cancellationToken);

        var completedAtUtc = timeProvider.GetUtcNow();
        if (outcome.IsSuccess)
        {
            report.MarkReady(outcome.DownloadUrl!, completedAtUtc);
        }
        else
        {
            report.MarkFailed(outcome.FailureReason ?? "Report generation failed.", completedAtUtc);
        }

        await unitOfWork.SaveChangesAsync(cancellationToken);

        if (outcome.IsSuccess)
        {
            await NotifyReadyAsync(domainEvent, cancellationToken);
        }
    }

    /// <summary>The user usually leaves the Reports page while this runs, so tell them it is done. It goes out at once
    /// (never in the daily digest) and only when push is on for them. The report is already saved as ready, so a failed
    /// send only shows on the notification row.</summary>
    private async Task NotifyReadyAsync(ReportRequestedDomainEvent domainEvent, CancellationToken cancellationToken)
    {
        var prefs = await preferences.GetByUserIdAsync(domainEvent.UserId, cancellationToken);
        if (prefs is { PushEnabled: false })
        {
            return;
        }

        var what = domainEvent.ReportType == ReportType.PriceHistory ? "price history" : "weekly summary";
        var notification = NotificationMessage.Create(
            domainEvent.UserId, NotificationChannel.Push, NotificationTitles.ReportReady, $"Your {what} report is ready to download.");
        if (notification.IsFailure)
        {
            return;
        }

        await DispatchAsync.SendAndMarkAsync(notification.Value, sender, timeProvider, cancellationToken);
        notifications.Add(notification.Value);
        await unitOfWork.SaveChangesAsync(cancellationToken);
    }
}
