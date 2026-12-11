namespace MolBhav.Application.Abstractions.Billing;

/// <summary>
/// Asks Google Play about a subscription purchase. The app only ever sends the purchase token; what it is worth
/// (product, expiry, whether it is still paid) is always read from Google, never trusted from the phone.
/// </summary>
public interface IGooglePlayBilling
{
    /// <summary>False when no package name or service account is set up, so every call would fail.</summary>
    bool IsConfigured { get; }

    /// <summary>The plan a Play product (and base plan) is sold as, or null when it is not linked to one.</summary>
    string? ResolvePlanCode(string productId, string? basePlanId);

    /// <summary>The Play product and base plan a plan is sold as, or null when it is not on Google Play.</summary>
    (string ProductId, string? BasePlanId)? ProductForPlan(string planCode);

    Task<GooglePlayLookup> GetPurchaseAsync(string purchaseToken, CancellationToken cancellationToken = default);

    /// <summary>Play refunds a purchase that is not acknowledged within three days.</summary>
    Task<bool> AcknowledgeAsync(string productId, string purchaseToken, CancellationToken cancellationToken = default);
}

/// <summary><see cref="Purchase"/> is null when Google does not know the token; <see cref="Unavailable"/> when Google could not be reached.</summary>
public sealed record GooglePlayLookup(GooglePlayPurchase? Purchase, bool Unavailable = false);

/// <param name="Entitled">True while the user has paid access: active, in grace period, or cancelled but not yet ended.</param>
/// <param name="ObfuscatedAccountId">The value the app attached at purchase time (the user's id).</param>
public sealed record GooglePlayPurchase(
    string ProductId,
    string? BasePlanId,
    bool Entitled,
    DateTimeOffset ExpiresAtUtc,
    bool AutoRenewing,
    string? ObfuscatedAccountId,
    bool AcknowledgementPending);
