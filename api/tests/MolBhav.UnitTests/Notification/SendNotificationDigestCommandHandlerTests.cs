using MolBhav.Application.Abstractions.Notifications;
using MolBhav.Application.Features.Notification.SendDigest;
using MolBhav.Domain.Notification;
using MolBhav.UnitTests.Billing;

namespace MolBhav.UnitTests.Notification;

public sealed class SendNotificationDigestCommandHandlerTests
{
    private readonly INotificationRepository _notifications = Substitute.For<INotificationRepository>();
    private readonly INotificationSender _sender = Substitute.For<INotificationSender>();
    private readonly Guid _ann = Guid.CreateVersion7();
    private readonly Guid _bob = Guid.CreateVersion7();

    private SendNotificationDigestCommandHandler CreateHandler() =>
        new(_notifications, _sender, new FixedTimeProvider(DateTimeOffset.UnixEpoch));

    private static NotificationMessage Pending(Guid user, string title, string body) =>
        NotificationMessage.Create(user, NotificationChannel.Push, title, body).Value;

    private void GivenPending(params NotificationMessage[] items) =>
        _notifications.GetPendingAlertPushesAsync(Arg.Any<CancellationToken>()).Returns(items);

    [Fact]
    public async Task Several_items_for_one_user_go_out_as_one_summary_push()
    {
        var first = Pending(_ann, NotificationTitles.PriceAlert, "Onion at Pune: price up 10%.");
        var second = Pending(_ann, NotificationTitles.PriceAlert, "Tomato at Solapur: price down 8%.");
        var deal = Pending(_ann, NotificationTitles.BuyingOpportunity, "Amla: 55% cheaper.");
        GivenPending(first, second, deal);
        _sender.SendAsync(Arg.Any<NotificationMessage>(), Arg.Any<CancellationToken>()).Returns(true);

        var result = await CreateHandler().Handle(new SendNotificationDigestCommand(), CancellationToken.None);

        await _sender.Received(1).SendAsync(
            Arg.Is<NotificationMessage>(n => n.Title == "MolBhav: 2 price alerts · 1 deal"
                && n.Body == "Tomato at Solapur: price down 8%. +2 more in the app."),
            Arg.Any<CancellationToken>());
        Assert.All(new[] { first, second, deal }, n => Assert.Equal(NotificationStatus.Sent, n.Status));
        Assert.Equal(new NotificationDigestResult(1, 1, 0), result.Value);
    }

    [Fact]
    public async Task A_single_item_is_sent_as_it_is()
    {
        var only = Pending(_ann, NotificationTitles.BuyingOpportunity, "Amla: 55% cheaper.");
        GivenPending(only);
        _sender.SendAsync(Arg.Any<NotificationMessage>(), Arg.Any<CancellationToken>()).Returns(true);

        await CreateHandler().Handle(new SendNotificationDigestCommand(), CancellationToken.None);

        await _sender.Received(1).SendAsync(only, Arg.Any<CancellationToken>());
        Assert.Equal(NotificationStatus.Sent, only.Status);
    }

    [Fact]
    public async Task Each_user_gets_their_own_push()
    {
        GivenPending(
            Pending(_ann, NotificationTitles.PriceAlert, "A."),
            Pending(_bob, NotificationTitles.PriceAlert, "B."));
        _sender.SendAsync(Arg.Any<NotificationMessage>(), Arg.Any<CancellationToken>()).Returns(true);

        var result = await CreateHandler().Handle(new SendNotificationDigestCommand(), CancellationToken.None);

        await _sender.Received(2).SendAsync(Arg.Any<NotificationMessage>(), Arg.Any<CancellationToken>());
        Assert.Equal(new NotificationDigestResult(2, 2, 0), result.Value);
    }

    [Fact]
    public async Task A_failed_send_marks_every_item_failed()
    {
        var first = Pending(_ann, NotificationTitles.PriceAlert, "A.");
        var second = Pending(_ann, NotificationTitles.BuyingOpportunity, "B.");
        GivenPending(first, second);
        _sender.SendAsync(Arg.Any<NotificationMessage>(), Arg.Any<CancellationToken>()).Returns(false);

        var result = await CreateHandler().Handle(new SendNotificationDigestCommand(), CancellationToken.None);

        Assert.All(new[] { first, second }, n => Assert.Equal(NotificationStatus.Failed, n.Status));
        Assert.Equal(new NotificationDigestResult(1, 0, 1), result.Value);
    }

    [Fact]
    public async Task Nothing_pending_sends_nothing()
    {
        GivenPending();

        var result = await CreateHandler().Handle(new SendNotificationDigestCommand(), CancellationToken.None);

        await _sender.DidNotReceive().SendAsync(Arg.Any<NotificationMessage>(), Arg.Any<CancellationToken>());
        Assert.Equal(new NotificationDigestResult(0, 0, 0), result.Value);
    }
}
