using Microsoft.Extensions.Logging;
using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Billing;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Application.Features.Billing.Models;
using MolBhav.Domain.Billing;
using MolBhav.Domain.Common.Results;
using MolBhav.Domain.Identity;

namespace MolBhav.Application.Features.Billing.GooglePlay;

/// <summary>
/// Turns a Google Play purchase into the user's Pro access. Google is the source of truth: the token is looked up,
/// the purchase must carry this user's id, and the expiry comes from Google. The subscription row follows the token,
/// so renewals simply move its expiry forward.
/// </summary>
internal sealed partial class VerifyGooglePlayPurchaseCommandHandler(
    IGooglePlayBilling googlePlay,
    ISubscriptionRepository subscriptions,
    IPlanRepository plans,
    IUserRepository users,
    ICurrentUser currentUser,
    TimeProvider timeProvider,
    ILogger<VerifyGooglePlayPurchaseCommandHandler> logger)
    : ICommandHandler<VerifyGooglePlayPurchaseCommand, SubscriptionResponse>
{
    public async Task<Result<SubscriptionResponse>> Handle(VerifyGooglePlayPurchaseCommand request, CancellationToken cancellationToken)
    {
        if (!googlePlay.IsConfigured)
        {
            return BillingErrors.GooglePlayNotConfigured;
        }

        var userId = currentUser.GetRequiredUserId();
        var now = timeProvider.GetUtcNow();

        var lookup = await googlePlay.GetPurchaseAsync(request.PurchaseToken, cancellationToken);
        if (lookup.Unavailable)
        {
            return BillingErrors.GatewayUnavailable;
        }

        if (lookup.Purchase is not { } purchase)
        {
            return BillingErrors.GooglePlayPurchaseInvalid;
        }

        // The app tags every purchase with the signed-in user's id. A token from another account is refused, so a
        // leaked token cannot be replayed to get someone else's Pro.
        if (!string.Equals(purchase.ObfuscatedAccountId, userId.ToString(), StringComparison.OrdinalIgnoreCase))
        {
            LogNotYours(logger, userId);
            return BillingErrors.GooglePlayNotYours;
        }

        var planCode = googlePlay.ResolvePlanCode(purchase.ProductId, purchase.BasePlanId);
        if (planCode is null)
        {
            LogUnknownProduct(logger, purchase.ProductId, purchase.BasePlanId);
            return BillingErrors.GooglePlayUnknownProduct;
        }

        var plan = await plans.GetByCodeAsync(planCode, cancellationToken);
        if (plan is null)
        {
            return BillingErrors.PlanNotFound;
        }

        if (purchase.Entitled
            && purchase.AcknowledgementPending
            && !await googlePlay.AcknowledgeAsync(purchase.ProductId, request.PurchaseToken, cancellationToken))
        {
            return BillingErrors.GatewayUnavailable;
        }

        var user = await users.GetByIdAsync(userId, cancellationToken);
        var subscription = await subscriptions.GetByGooglePlayTokenAsync(request.PurchaseToken, cancellationToken);

        if (subscription is not null && subscription.UserId != userId)
        {
            return BillingErrors.GooglePlayNotYours;
        }

        if (subscription is null)
        {
            if (!purchase.Entitled)
            {
                return BillingErrors.GooglePlayPurchaseInvalid;
            }

            var created = Subscription.CreateFromGooglePlay(
                userId, plan.Id, plan.BillingPeriod, plan.PricePaise, plan.Currency,
                request.PurchaseToken, purchase.ExpiresAtUtc, purchase.AutoRenewing, now);
            if (created.IsFailure)
            {
                return Result.Failure<SubscriptionResponse>(created.Error);
            }

            // A new purchase replaces whatever paid period the user had (an older Play token, or a Razorpay one).
            var current = await subscriptions.GetActiveByUserAsync(userId, cancellationToken);
            current?.Expire();

            subscription = created.Value;
            subscriptions.Add(subscription);
            user?.SetSubscriptionTier(SubscriptionTier.Pro);
            LogActivated(logger, subscription.Id, userId);
        }
        else if (subscription.ApplyGooglePlayState(purchase.Entitled, purchase.ExpiresAtUtc, purchase.AutoRenewing))
        {
            user?.SetSubscriptionTier(purchase.Entitled ? SubscriptionTier.Pro : SubscriptionTier.Free);
        }

        return new SubscriptionResponse(
            subscription.Id, subscription.PlanId, plan.Code, plan.Name,
            subscription.Status, subscription.BillingCycle, subscription.StartedAtUtc, subscription.ExpiresAtUtc,
            subscription.IsAutoRenew, subscription.CancelledAtUtc);
    }

    [LoggerMessage(Level = LogLevel.Warning, Message = "User {UserId} sent a Google Play purchase that belongs to another account.")]
    private static partial void LogNotYours(ILogger logger, Guid userId);

    [LoggerMessage(Level = LogLevel.Error, Message = "Google Play product {ProductId} (base plan {BasePlanId}) is not linked to a plan.")]
    private static partial void LogUnknownProduct(ILogger logger, string productId, string? basePlanId);

    [LoggerMessage(Level = LogLevel.Information, Message = "Subscription {SubscriptionId} activated for user {UserId} through Google Play.")]
    private static partial void LogActivated(ILogger logger, Guid subscriptionId, Guid userId);
}
