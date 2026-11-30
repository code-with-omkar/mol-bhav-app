using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Features.Identity.VerifyOtpWidget;
using MolBhav.Domain.Identity;
using MolBhav.Domain.SharedKernel;
using MolBhav.UnitTests.Billing;

namespace MolBhav.UnitTests.Identity;

public sealed class VerifyOtpWidgetCommandTests
{
    private readonly ILoginMethods _methods = Substitute.For<ILoginMethods>();
    private readonly IOtpWidget _widget = Substitute.For<IOtpWidget>();
    private readonly IUserRepository _users = Substitute.For<IUserRepository>();
    private readonly IRefreshTokenRepository _tokens = Substitute.For<IRefreshTokenRepository>();
    private readonly IJwtTokenService _jwt = Substitute.For<IJwtTokenService>();

    private VerifyOtpWidgetCommandHandler Handler() =>
        new(_methods, _widget, _users, _tokens, _jwt, new FixedTimeProvider(new DateTimeOffset(2026, 11, 30, 6, 0, 0, TimeSpan.Zero)));

    [Theory]
    [InlineData(null)]
    [InlineData("919999999999")]
    public async Task A_token_that_does_not_prove_this_number_signs_nobody_in(string? verified)
    {
        _methods.OtpEnabled.Returns(true);
        _widget.IsReady.Returns(true);
        _widget.VerifyAsync("token", Arg.Any<CancellationToken>()).Returns(verified);

        var result = await Handler().Handle(new VerifyOtpWidgetCommand("+919876543210", "token"), CancellationToken.None);

        Assert.Equal("Otp.Incorrect", result.Error.Code);
        _users.DidNotReceive().Add(Arg.Any<User>());
        _tokens.ReceivedCalls().ToList().ForEach(_ => Assert.Fail("No session may be issued."));
    }

    [Fact]
    public async Task It_is_refused_while_the_widget_is_not_configured()
    {
        _methods.OtpEnabled.Returns(true);

        var result = await Handler().Handle(new VerifyOtpWidgetCommand("+919876543210", "token"), CancellationToken.None);

        Assert.True(result.IsFailure);
        await _widget.DidNotReceiveWithAnyArgs().VerifyAsync(default!, default);
    }
}