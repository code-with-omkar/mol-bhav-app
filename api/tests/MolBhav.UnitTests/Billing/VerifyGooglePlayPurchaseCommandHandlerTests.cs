using Microsoft.Extensions.Logging.Abstractions;
using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Billing;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Features.Billing.GooglePlay;
using MolBhav.Domain.Billing;
using MolBhav.Domain.Identity;
using MolBhav.Domain.SharedKernel;
using static MolBhav.UnitTests.Billing.BillingTestData;

namespace MolBhav.UnitTests.Billing;

public sealed class VerifyGooglePlayPurchaseCommandHandlerTests
{
    private const string Token = "play-token-1";

    private readonly IGooglePlayBilling _googlePlay = Substitute.For<IGooglePlayBilling>();
    private readonly ISubscriptionRepository _subscriptions = Substitute.For<ISubscriptionRepository>();
    private readonly IPlanRepository _plans = Substitute.For<IPlanRepository>();
    private readonly IUserRepository _users = Substitute.For<IUserRepository>();
    private readonly Plan _plan = ProMonthly();
    private readonly User _user = User.Register(PhoneNumber.Create("9876543210").Value);
    private readonly VerifyGooglePlayPurchaseCommandHandler _handler;

    public VerifyGooglePlayPurchaseCommandHandlerTests()
    {
        var currentUser = Substitute.For<ICurrentUser>();
        currentUser.GetRequiredUserId().Returns(_user.Id);
        _users.GetByIdAsync(_user.Id, Arg.Any<CancellationToken>()).Returns(_user);
        _plans.GetByCodeAsync(_plan.Code, Arg.Any<CancellationToken>()).Returns(_plan);
        _googlePlay.IsConfigured.Returns(true);
        _googlePlay.ResolvePlanCode("molbhav_pro", "monthly").Returns(_plan.Code);
        _googlePlay.AcknowledgeAsync(Arg.Any<string>(), Arg.Any<string>(), Arg.Any<CancellationToken>()).Returns(true);

        _handler = new(_googlePlay, _subscriptions, _plans, _users, currentUser, new FixedTimeProvider(Now),
            NullLogger<VerifyGooglePlayPurchaseCommandHandler>.Instance);
    }

    private GooglePlayPurchase Purchase(bool entitled = true, string? accountId = null, bool ackPending = true, DateTimeOffset? expires = null) =>
        new("molbhav_pro", "monthly", entitled, expires ?? Now.AddMonths(1), true, accountId ?? _user.Id.ToString(), ackPending);

    private Task<MolBhav.Domain.Common.Results.Result<MolBhav.Application.Features.Billing.Models.SubscriptionResponse>> Verify() =>
        _handler.Handle(new VerifyGooglePlayPurchaseCommand(Token), CancellationToken.None);

    [Fact]
    public async Task Handle_NewPaidPurchase_AcknowledgesAndMakesTheUserPro()
    {
        _googlePlay.GetPurchaseAsync(Token, Arg.Any<CancellationToken>()).Returns(new GooglePlayLookup(Purchase()));

        var result = await Verify();

        Assert.True(result.IsSuccess);
        Assert.Equal(SubscriptionStatus.Active, result.Value.Status);
        Assert.Equal(Now.AddMonths(1), result.Value.ExpiresAtUtc);
        Assert.Equal(SubscriptionTier.Pro, _user.SubscriptionTier);
        _subscriptions.Received(1).Add(Arg.Is<Subscription>(s => s.GooglePlayPurchaseToken == Token));
        await _googlePlay.Received(1).AcknowledgeAsync("molbhav_pro", Token, Arg.Any<CancellationToken>());
    }

    [Fact]
    public async Task Handle_PurchaseOfAnotherAccount_IsRefused()
    {
        _googlePlay.GetPurchaseAsync(Token, Arg.Any<CancellationToken>())
            .Returns(new GooglePlayLookup(Purchase(accountId: Guid.NewGuid().ToString())));

        var result = await Verify();

        Assert.Equal(BillingErrors.GooglePlayNotYours, result.Error);
        Assert.Equal(SubscriptionTier.Free, _user.SubscriptionTier);
    }

    [Fact]
    public async Task Handle_PurchaseWithoutAnAccountTag_IsRefused()
    {
        _googlePlay.GetPurchaseAsync(Token, Arg.Any<CancellationToken>())
            .Returns(new GooglePlayLookup(Purchase() with { ObfuscatedAccountId = null }));

        var result = await Verify();

        Assert.Equal(BillingErrors.GooglePlayNotYours, result.Error);
    }

    [Fact]
    public async Task Handle_UnknownToken_IsInvalid()
    {
        _googlePlay.GetPurchaseAsync(Token, Arg.Any<CancellationToken>()).Returns(new GooglePlayLookup(null));

        var result = await Verify();

        Assert.Equal(BillingErrors.GooglePlayPurchaseInvalid, result.Error);
    }

    [Fact]
    public async Task Handle_GoogleUnreachable_ChangesNothing()
    {
        _googlePlay.GetPurchaseAsync(Token, Arg.Any<CancellationToken>()).Returns(new GooglePlayLookup(null, Unavailable: true));

        var result = await Verify();

        Assert.Equal(BillingErrors.GatewayUnavailable, result.Error);
        Assert.Equal(SubscriptionTier.Free, _user.SubscriptionTier);
    }

    [Fact]
    public async Task Handle_ProductNotLinkedToAPlan_IsRefused()
    {
        // NSubstitute answers an unset string with "", so "not linked" has to be stated.
        _googlePlay.ResolvePlanCode("other", "monthly").Returns((string?)null);
        _googlePlay.GetPurchaseAsync(Token, Arg.Any<CancellationToken>())
            .Returns(new GooglePlayLookup(Purchase() with { ProductId = "other" }));

        var result = await Verify();

        Assert.Equal(BillingErrors.GooglePlayUnknownProduct, result.Error);
    }

    [Fact]
    public async Task Handle_FailedAcknowledgement_DoesNotGrantAccess()
    {
        _googlePlay.GetPurchaseAsync(Token, Arg.Any<CancellationToken>()).Returns(new GooglePlayLookup(Purchase()));
        _googlePlay.AcknowledgeAsync(Arg.Any<string>(), Arg.Any<string>(), Arg.Any<CancellationToken>()).Returns(false);

        var result = await Verify();

        Assert.Equal(BillingErrors.GatewayUnavailable, result.Error);
        Assert.Equal(SubscriptionTier.Free, _user.SubscriptionTier);
    }

    [Fact]
    public async Task Handle_RenewedPurchase_MovesTheExpiryForward()
    {
        var existing = Subscription.CreateFromGooglePlay(
            _user.Id, _plan.Id, _plan.BillingPeriod, _plan.PricePaise, _plan.Currency, Token, Now, true, Now.AddMonths(-1)).Value;
        _subscriptions.GetByGooglePlayTokenAsync(Token, Arg.Any<CancellationToken>()).Returns(existing);
        _googlePlay.GetPurchaseAsync(Token, Arg.Any<CancellationToken>())
            .Returns(new GooglePlayLookup(Purchase(ackPending: false, expires: Now.AddMonths(1))));

        var result = await Verify();

        Assert.True(result.IsSuccess);
        Assert.Equal(Now.AddMonths(1), existing.ExpiresAtUtc);
        _subscriptions.DidNotReceive().Add(Arg.Any<Subscription>());
    }

    [Fact]
    public async Task Handle_EndedPurchase_DowngradesTheUser()
    {
        _user.SetSubscriptionTier(SubscriptionTier.Pro);
        var existing = Subscription.CreateFromGooglePlay(
            _user.Id, _plan.Id, _plan.BillingPeriod, _plan.PricePaise, _plan.Currency, Token, Now.AddDays(5), true, Now.AddMonths(-1)).Value;
        _subscriptions.GetByGooglePlayTokenAsync(Token, Arg.Any<CancellationToken>()).Returns(existing);
        _googlePlay.GetPurchaseAsync(Token, Arg.Any<CancellationToken>())
            .Returns(new GooglePlayLookup(Purchase(entitled: false, ackPending: false)));

        var result = await Verify();

        Assert.True(result.IsSuccess);
        Assert.Equal(SubscriptionStatus.Expired, existing.Status);
        Assert.Equal(SubscriptionTier.Free, _user.SubscriptionTier);
    }
}
