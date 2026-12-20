using MolBhav.Application.Abstractions.Data;
using MolBhav.Application.Abstractions.Notifications;
using MolBhav.Application.Abstractions.Reporting;
using MolBhav.Application.Features.Reporting.GenerateReport;
using MolBhav.Domain.Notification;
using MolBhav.Domain.Reporting;
using MolBhav.Domain.Reporting.Events;
using MolBhav.UnitTests.Billing;

namespace MolBhav.UnitTests.Reporting;

public sealed class GenerateReportHandlerTests
{
    private readonly IReportRepository _reports = Substitute.For<IReportRepository>();
    private readonly IReportGenerator _generator = Substitute.For<IReportGenerator>();
    private readonly INotificationRepository _notifications = Substitute.For<INotificationRepository>();
    private readonly INotificationPreferencesRepository _preferences = Substitute.For<INotificationPreferencesRepository>();
    private readonly INotificationSender _sender = Substitute.For<INotificationSender>();
    private readonly IUnitOfWork _unitOfWork = Substitute.For<IUnitOfWork>();
    private readonly Guid _user = Guid.CreateVersion7();

    private GenerateReportHandler CreateHandler() =>
        new(_reports, _generator, _notifications, _preferences, _sender, _unitOfWork, new FixedTimeProvider(DateTimeOffset.UnixEpoch));

    private ReportRequestedDomainEvent GivenReport(ReportType type, ReportGenerationOutcome outcome)
    {
        var report = Report.Create(_user, type, ReportFormat.Pdf, "{}", DateTimeOffset.UnixEpoch).Value;
        _reports.GetByIdAsync(report.Id, Arg.Any<CancellationToken>()).Returns(report);
        _generator.GenerateAsync(Arg.Any<ReportGenerationRequest>(), Arg.Any<CancellationToken>()).Returns(outcome);
        _sender.SendAsync(Arg.Any<NotificationMessage>(), Arg.Any<CancellationToken>()).Returns(true);
        return new ReportRequestedDomainEvent(report.Id, _user, type, ReportFormat.Pdf, "{}");
    }

    [Fact]
    public async Task A_ready_report_sends_a_push_at_once()
    {
        var evt = GivenReport(ReportType.WeeklySummary, ReportGenerationOutcome.Success("file"));

        await CreateHandler().HandleAsync(evt, CancellationToken.None);

        await _sender.Received(1).SendAsync(
            Arg.Is<NotificationMessage>(n => n.Channel == NotificationChannel.Push
                && n.Title == NotificationTitles.ReportReady
                && n.Body == "Your weekly summary report is ready to download."),
            Arg.Any<CancellationToken>());
        _notifications.Received(1).Add(Arg.Is<NotificationMessage>(n => n.Status == NotificationStatus.Sent));
    }

    [Fact]
    public async Task A_price_history_report_says_so()
    {
        var evt = GivenReport(ReportType.PriceHistory, ReportGenerationOutcome.Success("file"));

        await CreateHandler().HandleAsync(evt, CancellationToken.None);

        await _sender.Received(1).SendAsync(
            Arg.Is<NotificationMessage>(n => n.Body == "Your price history report is ready to download."),
            Arg.Any<CancellationToken>());
    }

    [Fact]
    public async Task No_push_when_the_user_turned_push_off()
    {
        var evt = GivenReport(ReportType.WeeklySummary, ReportGenerationOutcome.Success("file"));
        var prefs = NotificationPreferences.CreateDefault(_user);
        prefs.Update(push: false, alertPush: true, priceUpdatePush: false, whatsApp: false, alertWhatsApp: false);
        _preferences.GetByUserIdAsync(_user, Arg.Any<CancellationToken>()).Returns(prefs);

        await CreateHandler().HandleAsync(evt, CancellationToken.None);

        await _sender.DidNotReceive().SendAsync(Arg.Any<NotificationMessage>(), Arg.Any<CancellationToken>());
    }

    [Fact]
    public async Task A_failed_report_sends_no_push()
    {
        var evt = GivenReport(ReportType.WeeklySummary, ReportGenerationOutcome.Failed("boom"));

        await CreateHandler().HandleAsync(evt, CancellationToken.None);

        await _sender.DidNotReceive().SendAsync(Arg.Any<NotificationMessage>(), Arg.Any<CancellationToken>());
    }
}
