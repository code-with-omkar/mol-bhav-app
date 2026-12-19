using System.Globalization;
using MolBhav.Application.Abstractions.Catalog;
using MolBhav.Application.Abstractions.Data;
using MolBhav.Application.Abstractions.Events;
using MolBhav.Application.Abstractions.Market;
using MolBhav.Application.Abstractions.Notifications;
using MolBhav.Domain.Alerting.Events;
using MolBhav.Domain.Catalog;
using MolBhav.Domain.Notification;

namespace MolBhav.Application.Features.Notification.SendAlertNotification;

/// <summary>Reacts to a triggered price-move alert (BRD §15) by notifying the user on each channel they chose for
/// alerts: push (on unless switched off) and WhatsApp (opt-in). Each channel gets its own notification row so a
/// failure on one never hides delivery on the other. Runs outside <c>UnitOfWorkBehavior</c> (dispatched from the
/// outbox, not through MediatR), so it commits its own unit of work.</summary>
internal sealed class AlertNotificationHandler(
    IProductRepository products,
    IMandiRepository mandis,
    ISupplierRepository suppliers,
    INotificationRepository notifications,
    INotificationPreferencesRepository preferences,
    INotificationSender sender,
    INotificationChannels availableChannels,
    IUnitOfWork unitOfWork,
    TimeProvider timeProvider) : IDomainEventHandler<AlertTriggeredDomainEvent>
{
    public const string Title = "Price alert triggered";

    // Notifications go out in English, like buying opportunities.
    private const string Language = "en";

    public async Task HandleAsync(AlertTriggeredDomainEvent domainEvent, CancellationToken cancellationToken)
    {
        var prefs = await preferences.GetByUserIdAsync(domainEvent.UserId, cancellationToken);
        var channels = AlertChannels.For(prefs, availableChannels.WhatsAppAvailable);
        if (channels.Count == 0)
        {
            return;
        }

        var body = await BodyAsync(domainEvent, cancellationToken);
        var target = new NotificationTarget(domainEvent.ProductId, domainEvent.MandiId);

        foreach (var channel in channels)
        {
            var notification = NotificationMessage.Create(domainEvent.UserId, channel, Title, body);
            if (notification.IsFailure)
            {
                continue;
            }

            notification.Value.PointTo(target);
            await DispatchAsync.SendAndMarkAsync(notification.Value, sender, timeProvider, cancellationToken);
            notifications.Add(notification.Value);
        }

        await unitOfWork.SaveChangesAsync(cancellationToken);
    }

    /// <summary>"Onion at Pune APMC: price up 5%, now ₹2100 (was ₹2000)." A name that cannot be found is left out.</summary>
    private async Task<string> BodyAsync(AlertTriggeredDomainEvent domainEvent, CancellationToken cancellationToken)
    {
        // Read the direction off the move itself — it holds for the price-level types too, where the threshold
        // type says which way the level was crossed but not which way the price went.
        var direction = domainEvent.PercentChange <= 0 ? "down" : "up";
        var move = string.Create(
            CultureInfo.InvariantCulture,
            $"price {direction} {Math.Abs(domainEvent.PercentChange):0.##}%, now ₹{domainEvent.NewPrice:0.##} (was ₹{domainEvent.PreviousPrice:0.##}).");

        var product = await products.GetByIdAsync(domainEvent.ProductId, cancellationToken);
        var name = product is null ? null : NameOf(product.Translations);
        if (name is null)
        {
            return string.Concat("P", move.AsSpan(1));
        }

        var variant = product!.Variants.FirstOrDefault(v => v.Id == domainEvent.VariantId);
        if (variant is not null && NameOf(variant.Translations) is { } variantName)
        {
            name = $"{name} ({variantName})";
        }

        string? place = null;
        if (domainEvent.MandiId is { } mandiId)
        {
            place = (await mandis.GetByIdAsync(mandiId, cancellationToken))?.Name;
        }
        else if (domainEvent.SupplierId is { } supplierId)
        {
            place = (await suppliers.GetByIdAsync(supplierId, cancellationToken))?.Name;
        }

        return place is null ? $"{name}: {move}" : $"{name} at {place}: {move}";
    }

    private static string? NameOf(IReadOnlyCollection<CatalogTranslation> translations) =>
        translations.FirstOrDefault(t => t.LanguageCode == Language)?.Name;
}
