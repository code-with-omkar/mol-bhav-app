using MolBhav.Application.Abstractions.Catalog;
using MolBhav.Application.Abstractions.Data;
using MolBhav.Application.Abstractions.Market;
using MolBhav.Application.Abstractions.Notifications;
using MolBhav.Application.Features.Notification.SendAlertNotification;
using MolBhav.Domain.Alerting;
using MolBhav.Domain.Alerting.Events;
using MolBhav.Domain.Catalog;
using MolBhav.Domain.Market;
using MolBhav.Domain.Notification;
using MolBhav.Domain.Pricing;
using MolBhav.Domain.SharedKernel;

namespace MolBhav.UnitTests.Notification;

public sealed class AlertNotificationHandlerTests
{
    private readonly IProductRepository _products = Substitute.For<IProductRepository>();
    private readonly IMandiRepository _mandis = Substitute.For<IMandiRepository>();
    private readonly ISupplierRepository _suppliers = Substitute.For<ISupplierRepository>();
    private readonly INotificationRepository _notifications = Substitute.For<INotificationRepository>();
    private readonly INotificationPreferencesRepository _preferences = Substitute.For<INotificationPreferencesRepository>();
    private readonly IUnitOfWork _unitOfWork = Substitute.For<IUnitOfWork>();
    private readonly Guid _user = Guid.CreateVersion7();

    private AlertNotificationHandler CreateHandler() =>
        new(_products, _mandis, _suppliers, _notifications, _preferences, _unitOfWork);

    private AlertTriggeredDomainEvent Event() => new(
        Guid.CreateVersion7(), _user, Guid.CreateVersion7(), Guid.CreateVersion7(), null,
        LocationKind.Mandi, Guid.CreateVersion7(), null, 2000m, 2200m, 10m, AlertThresholdType.PriceChange);

    private void GivenPreferences(bool push, bool alertPush, bool whatsApp, bool alertWhatsApp)
    {
        var prefs = NotificationPreferences.CreateDefault(_user);
        prefs.Update(push, alertPush, priceUpdatePush: false, whatsApp, alertWhatsApp);
        _preferences.GetByUserIdAsync(_user, Arg.Any<CancellationToken>()).Returns(prefs);
    }

    [Fact]
    public async Task Saves_one_unsent_push_and_nothing_on_whatsapp_even_when_whatsapp_is_on()
    {
        GivenPreferences(push: true, alertPush: true, whatsApp: true, alertWhatsApp: true);

        await CreateHandler().HandleAsync(Event(), CancellationToken.None);

        _notifications.Received(1).Add(Arg.Is<NotificationMessage>(
            n => n.Channel == NotificationChannel.Push && n.Status == NotificationStatus.Pending));
        _notifications.DidNotReceive().Add(Arg.Is<NotificationMessage>(n => n.Channel == NotificationChannel.WhatsApp));
        await _unitOfWork.Received(1).SaveChangesAsync(Arg.Any<CancellationToken>());
    }

    [Theory]
    [InlineData(2000, 2200, 10, "Price up 10%, now ₹2200 (was ₹2000).")]
    [InlineData(55, 52.5, -4.5454, "Price down 4.55%, now ₹52.5 (was ₹55).")]
    public async Task The_message_says_which_way_the_price_moved_and_shows_rupees(
        double previous, double now, double percent, string expected)
    {
        GivenPreferences(push: true, alertPush: true, whatsApp: false, alertWhatsApp: false);
        var added = new List<NotificationMessage>();
        _notifications.Add(Arg.Do<NotificationMessage>(added.Add));
        var move = Event() with
        {
            PreviousPrice = (decimal)previous,
            NewPrice = (decimal)now,
            PercentChange = (decimal)percent,
        };

        await CreateHandler().HandleAsync(move, CancellationToken.None);

        Assert.Equal(expected, added.Single().Body);
    }

    [Fact]
    public async Task The_message_names_the_product_and_market_and_points_to_them()
    {
        GivenPreferences(push: true, alertPush: true, whatsApp: false, alertWhatsApp: false);
        var added = new List<NotificationMessage>();
        _notifications.Add(Arg.Do<NotificationMessage>(added.Add));
        var move = Event();
        var onion = Product.Create(
            CatalogCode.Create("onion").Value,
            Guid.CreateVersion7(),
            Guid.CreateVersion7(),
            1,
            null,
            [CatalogTranslation.Create(LanguageCode.English, "Onion").Value]).Value;
        _products.GetByIdAsync(move.ProductId, Arg.Any<CancellationToken>()).Returns(onion);
        var pune = Mandi.Create(MarketCode.Create("apmc-pune").Value, Guid.CreateVersion7(), "Pune APMC").Value;
        _mandis.GetByIdAsync(move.MandiId!.Value, Arg.Any<CancellationToken>()).Returns(pune);

        await CreateHandler().HandleAsync(move, CancellationToken.None);

        Assert.Equal("Onion at Pune APMC: price up 10%, now ₹2200 (was ₹2000).", added.Single().Body);
        Assert.Equal(new NotificationTarget(move.ProductId, move.MandiId), added.Single().Target);
    }

    [Fact]
    public async Task Without_saved_preferences_saves_an_unsent_push()
    {
        _preferences.GetByUserIdAsync(_user, Arg.Any<CancellationToken>()).Returns((NotificationPreferences?)null);

        await CreateHandler().HandleAsync(Event(), CancellationToken.None);

        _notifications.Received(1).Add(Arg.Is<NotificationMessage>(n => n.Channel == NotificationChannel.Push));
    }

    [Fact]
    public async Task Sends_nothing_when_both_alert_channels_are_off()
    {
        GivenPreferences(push: true, alertPush: false, whatsApp: true, alertWhatsApp: false);

        await CreateHandler().HandleAsync(Event(), CancellationToken.None);

        _notifications.DidNotReceive().Add(Arg.Any<NotificationMessage>());
        await _unitOfWork.DidNotReceive().SaveChangesAsync(Arg.Any<CancellationToken>());
    }
}
