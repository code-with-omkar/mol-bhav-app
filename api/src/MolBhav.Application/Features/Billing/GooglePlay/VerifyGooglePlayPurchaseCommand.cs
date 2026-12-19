using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Application.Features.Billing.Models;

namespace MolBhav.Application.Features.Billing.GooglePlay;

/// <summary>Sent after a Google Play purchase, a restore, or at app start. Safe to repeat: the result is whatever Google says now.</summary>
public sealed record VerifyGooglePlayPurchaseCommand(string PurchaseToken) : ICommand<SubscriptionResponse>;
