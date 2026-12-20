using MediatR;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using MolBhav.Application.Features.Notification.SendDigest;
using MolBhav.Domain.Ingestion;

namespace MolBhav.Infrastructure.Notifications;

/// <summary>Sends the alert digest once per IST day, after <see cref="NotificationDigestOptions.DailyRunTimeIst"/>.
/// Only unsent items are picked up, so a restart or a second instance repeating the run cannot send an item twice; a
/// failed attempt is retried on the next poll.</summary>
internal sealed partial class NotificationDigestBackgroundService(
    IServiceScopeFactory scopeFactory,
    IOptions<NotificationDigestOptions> options,
    TimeProvider timeProvider,
    ILogger<NotificationDigestBackgroundService> logger) : BackgroundService
{
    private DateOnly _lastRunOn = DateOnly.MinValue;

    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        var settings = options.Value;
        if (!settings.Enabled || !settings.TryGetRunTime(out var runAt))
        {
            LogDisabled(logger);
            return;
        }

        using var timer = new PeriodicTimer(TimeSpan.FromMinutes(settings.PollMinutes), timeProvider);

        try
        {
            do
            {
                var nowUtc = timeProvider.GetUtcNow();
                var nowIst = nowUtc.ToOffset(IngestionSchedule.IstOffset);
                var today = IngestionDates.TodayIst(nowUtc);
                if (_lastRunOn == today || TimeOnly.FromDateTime(nowIst.DateTime) < runAt)
                {
                    continue;
                }

                try
                {
                    await using var scope = scopeFactory.CreateAsyncScope();
                    var sender = scope.ServiceProvider.GetRequiredService<ISender>();
                    var result = await sender.Send(new SendNotificationDigestCommand(), stoppingToken);
                    if (result.IsSuccess)
                    {
                        _lastRunOn = today;
                        LogSent(logger, result.Value.Users, result.Value.Sent, result.Value.Failed);
                    }
                    else
                    {
                        LogRejected(logger, result.Error.Code);
                    }
                }
                catch (Exception ex) when (ex is not OperationCanceledException)
                {
                    LogFailed(logger, ex);
                }
            }
            while (await timer.WaitForNextTickAsync(stoppingToken));
        }
        catch (OperationCanceledException) when (stoppingToken.IsCancellationRequested)
        {
            // Graceful shutdown.
        }
    }

    [LoggerMessage(Level = LogLevel.Information, Message = "Daily alert digest is disabled by configuration")]
    private static partial void LogDisabled(ILogger logger);

    [LoggerMessage(Level = LogLevel.Information, Message = "Alert digest: {Users} user(s), {Sent} sent, {Failed} failed")]
    private static partial void LogSent(ILogger logger, int users, int sent, int failed);

    [LoggerMessage(Level = LogLevel.Warning, Message = "Alert digest was rejected: {ErrorCode}")]
    private static partial void LogRejected(ILogger logger, string errorCode);

    [LoggerMessage(Level = LogLevel.Error, Message = "Alert digest failed")]
    private static partial void LogFailed(ILogger logger, Exception exception);
}
