using FluentValidation;
using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Domain.Common.Results;
using MolBhav.Domain.Identity;
using MolBhav.Domain.SharedKernel;

namespace MolBhav.Application.Features.Identity.ResetPasswordWidget;

/// <summary>"Forgot password" through the OTP widget: its token proves the number, and the new password is set.</summary>
public sealed record ResetPasswordWidgetCommand(string PhoneNumber, string AccessToken, string NewPassword) : ICommand;

internal sealed class ResetPasswordWidgetCommandValidator : AbstractValidator<ResetPasswordWidgetCommand>
{
    public ResetPasswordWidgetCommandValidator()
    {
        RuleFor(x => x.PhoneNumber).NotEmpty().MaximumLength(20);
        RuleFor(x => x.AccessToken).NotEmpty().MaximumLength(4096);
        // Checked before the handler runs, so a weak password does not use the token up.
        RuleFor(x => x.NewPassword).NewPassword();
    }
}

internal sealed class ResetPasswordWidgetCommandHandler(
    ILoginMethods loginMethods,
    IOtpWidget otpWidget,
    IUserRepository users,
    IPasswordHasher passwordHasher,
    IRefreshTokenRepository refreshTokens,
    TimeProvider timeProvider)
    : ICommandHandler<ResetPasswordWidgetCommand>
{
    public async Task<Result> Handle(ResetPasswordWidgetCommand request, CancellationToken cancellationToken)
    {
        if (!loginMethods.PasswordEnabled || !otpWidget.IsReady)
        {
            return Result.Failure(IdentityErrors.LoginMethodDisabled);
        }

        var phoneResult = PhoneNumber.Create(request.PhoneNumber);
        if (phoneResult.IsFailure)
        {
            return Result.Failure(phoneResult.Error);
        }

        var phone = phoneResult.Value;
        var verified = await otpWidget.VerifyAsync(request.AccessToken, cancellationToken);
        if (verified is null || !string.Equals(verified.TrimStart('+'), phone.Value.TrimStart('+'), StringComparison.Ordinal))
        {
            return Result.Failure(Error.Validation("Otp.Incorrect", "The verification code could not be confirmed. Request a new one."));
        }

        // The caller has proven the number is theirs, so saying it has no account gives nothing away.
        var user = await users.GetByPhoneNumberAsync(phone, cancellationToken);
        if (user is null)
        {
            return Result.Failure(Error.Validation("Auth.AccountNotFound", "No account uses this mobile number. Create an account instead."));
        }

        if (user.Status != UserStatus.Active)
        {
            return Result.Failure(Error.Forbidden("User.Suspended", "This account has been suspended. Contact support."));
        }

        user.SetPassword(passwordHasher.Hash(request.NewPassword));

        // Whoever held the old password or an old session is signed out.
        var now = timeProvider.GetUtcNow();
        foreach (var grant in await refreshTokens.GetActiveForUserAsync(user.Id, cancellationToken))
        {
            grant.Revoke(now);
        }

        return Result.Success();
    }
}
