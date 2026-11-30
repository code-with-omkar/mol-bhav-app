using FluentValidation;
using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Application.Features.Identity.VerifyOtp;
using MolBhav.Domain.Common.Results;
using MolBhav.Domain.Identity;
using MolBhav.Domain.SharedKernel;

namespace MolBhav.Application.Features.Identity.VerifyOtpWidget;

/// <summary>OTP login through the provider's widget: the number the app typed and the token the widget gave it.</summary>
public sealed record VerifyOtpWidgetCommand(string PhoneNumber, string AccessToken) : ICommand<VerifyOtpResponse>;

internal sealed class VerifyOtpWidgetCommandValidator : AbstractValidator<VerifyOtpWidgetCommand>
{
    public VerifyOtpWidgetCommandValidator()
    {
        RuleFor(x => x.PhoneNumber).NotEmpty().MaximumLength(20);
        RuleFor(x => x.AccessToken).NotEmpty().MaximumLength(4096);
    }
}

internal sealed class VerifyOtpWidgetCommandHandler(
    ILoginMethods loginMethods,
    IOtpWidget otpWidget,
    IUserRepository users,
    IRefreshTokenRepository refreshTokens,
    IJwtTokenService jwtTokenService,
    TimeProvider timeProvider)
    : ICommandHandler<VerifyOtpWidgetCommand, VerifyOtpResponse>
{
    public async Task<Result<VerifyOtpResponse>> Handle(VerifyOtpWidgetCommand request, CancellationToken cancellationToken)
    {
        if (!loginMethods.OtpEnabled || !otpWidget.IsReady)
        {
            return IdentityErrors.LoginMethodDisabled;
        }

        var phoneResult = PhoneNumber.Create(request.PhoneNumber);
        if (phoneResult.IsFailure)
        {
            return Result.Failure<VerifyOtpResponse>(phoneResult.Error);
        }

        // Only the number the provider names is trusted; it must be the one signing in.
        var verified = await otpWidget.VerifyAsync(request.AccessToken, cancellationToken);
        var phone = phoneResult.Value;
        if (verified is null || !string.Equals(verified.TrimStart('+'), phone.Value.TrimStart('+'), StringComparison.Ordinal))
        {
            return Error.Validation("Otp.Incorrect", "The verification code could not be confirmed. Request a new one.");
        }

        return await OtpSignIn.SignInAsync(phone, users, refreshTokens, jwtTokenService, timeProvider.GetUtcNow(), cancellationToken);
    }
}
