using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Features.Identity.ResetPasswordWidget;
using MolBhav.Domain.Identity;
using MolBhav.Domain.SharedKernel;
using MolBhav.UnitTests.Billing;

namespace MolBhav.UnitTests.Identity;

public sealed class ResetPasswordWidgetCommandTests
{
    private readonly ILoginMethods _methods = Substitute.For<ILoginMethods>();
    private readonly IOtpWidget _widget = Substitute.For<IOtpWidget>();
    private readonly IUserRepository _users = Substitute.For<IUserRepository>();
    private readonly IPasswordHasher _hasher = Substitute.For<IPasswordHasher>();
    private readonly IRefreshTokenRepository _tokens = Substitute.For<IRefreshTokenRepository>();
    private readonly User _user = User.Register(PhoneNumber.Create("+919876543210").Value);

    public ResetPasswordWidgetCommandTests()
    {
        _methods.PasswordEnabled.Returns(true);
        _widget.IsReady.Returns(true);
        _hasher.Hash("Secret@12345").Returns("hashed");
        _users.GetByPhoneNumberAsync(Arg.Any<PhoneNumber>(), Arg.Any<CancellationToken>()).Returns(_user);
        _tokens.GetActiveForUserAsync(_user.Id, Arg.Any<CancellationToken>()).Returns([]);
    }

    private Task<MolBhav.Domain.Common.Results.Result> Reset() =>
        new ResetPasswordWidgetCommandHandler(
                _methods, _widget, _users, _hasher, _tokens, new FixedTimeProvider(new DateTimeOffset(2026, 11, 30, 6, 0, 0, TimeSpan.Zero)))
            .Handle(new ResetPasswordWidgetCommand("+919876543210", "token", "Secret@12345"), CancellationToken.None);

    [Fact]
    public async Task A_proven_number_gets_the_new_password_and_old_sessions_end()
    {
        _widget.VerifyAsync("token", Arg.Any<CancellationToken>()).Returns("919876543210");

        Assert.True((await Reset()).IsSuccess);
        _hasher.Received(1).Hash("Secret@12345");
        await _tokens.Received(1).GetActiveForUserAsync(_user.Id, Arg.Any<CancellationToken>());
    }

    [Theory]
    [InlineData(null)]
    [InlineData("919999999999")]
    public async Task A_token_for_another_number_changes_nothing(string? verified)
    {
        _widget.VerifyAsync("token", Arg.Any<CancellationToken>()).Returns(verified);

        Assert.Equal("Otp.Incorrect", (await Reset()).Error.Code);
        _hasher.DidNotReceiveWithAnyArgs().Hash(default!);
    }

    [Fact]
    public async Task A_proven_number_without_an_account_is_told_so()
    {
        _widget.VerifyAsync("token", Arg.Any<CancellationToken>()).Returns("919876543210");
        _users.GetByPhoneNumberAsync(Arg.Any<PhoneNumber>(), Arg.Any<CancellationToken>()).Returns((User?)null);

        Assert.Equal("Auth.AccountNotFound", (await Reset()).Error.Code);
    }
}