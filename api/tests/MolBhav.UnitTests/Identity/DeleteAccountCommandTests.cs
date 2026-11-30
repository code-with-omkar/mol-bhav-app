using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Billing;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Features.Identity.DeleteAccount;
using MolBhav.Domain.Identity;
using MolBhav.Domain.SharedKernel;

namespace MolBhav.UnitTests.Identity;

public sealed class DeleteAccountCommandTests
{
    private static readonly PhoneNumber Phone = PhoneNumber.Create("+919876543210").Value;

    private readonly IUserRepository _users = Substitute.For<IUserRepository>();
    private readonly ICurrentUser _currentUser = Substitute.For<ICurrentUser>();
    private readonly IPasswordHasher _hasher = Substitute.For<IPasswordHasher>();
    private readonly ISubscriptionRepository _subscriptions = Substitute.For<ISubscriptionRepository>();
    private readonly IAccountEraser _eraser = Substitute.For<IAccountEraser>();

    private DeleteAccountCommandHandler Handler(User user)
    {
        _currentUser.GetRequiredUserId().Returns(user.Id);
        _users.GetByIdAsync(user.Id, Arg.Any<CancellationToken>()).Returns(user);
        _hasher.Verify("hash", "right").Returns(PasswordVerificationResult.Success);
        return new DeleteAccountCommandHandler(_users, _currentUser, _hasher, _subscriptions, _eraser);
    }

    [Fact]
    public async Task The_right_password_erases_the_account()
    {
        var user = User.RegisterWithPassword(Phone, "hash");

        var result = await Handler(user).Handle(new("right"), CancellationToken.None);

        Assert.True(result.IsSuccess);
        await _eraser.Received(1).EraseAsync(user.Id, Phone, Arg.Any<CancellationToken>());
    }

    [Theory]
    [InlineData("wrong")]
    [InlineData(null)]
    public async Task Without_the_password_nothing_is_erased(string? password)
    {
        var user = User.RegisterWithPassword(Phone, "hash");

        var result = await Handler(user).Handle(new(password), CancellationToken.None);

        Assert.Equal("Password.CurrentIncorrect", result.Error.Code);
        await _eraser.DidNotReceiveWithAnyArgs().EraseAsync(default, default!, default);
    }

    [Fact]
    public async Task An_account_without_a_password_needs_none()
    {
        var user = User.Register(Phone);

        Assert.True((await Handler(user).Handle(new(null), CancellationToken.None)).IsSuccess);
    }
}