using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Features.Identity.VerifyOtp;
using MolBhav.Domain.Common.Results;
using MolBhav.Domain.Identity;
using MolBhav.Domain.SharedKernel;

namespace MolBhav.Application.Features.Identity;

/// <summary>Signs in the owner of a phone number that was just proven, registering them on the first time.</summary>
internal static class OtpSignIn
{
    public static async Task<Result<VerifyOtpResponse>> SignInAsync(
        PhoneNumber phone,
        IUserRepository users,
        IRefreshTokenRepository refreshTokens,
        IJwtTokenService jwtTokenService,
        DateTimeOffset now,
        CancellationToken cancellationToken)
    {
        var user = await users.GetByPhoneNumberAsync(phone, cancellationToken);
        var isNewUser = user is null;

        if (user is null)
        {
            user = User.Register(phone);
            users.Add(user);
        }
        else if (user.Status != UserStatus.Active)
        {
            return Error.Forbidden("User.Suspended", "This account has been suspended. Contact support.");
        }

        user.RecordLogin(now);

        var accessToken = jwtTokenService.CreateAccessToken(TokenSubjects.For(user));
        var refreshToken = jwtTokenService.CreateRefreshToken();
        refreshTokens.Add(RefreshTokenGrant.IssueInitial(user.Id, refreshToken.TokenHash, refreshToken.ExpiresAtUtc));

        return new VerifyOtpResponse(
            OtpVerificationOutcome.Verified,
            user.Id,
            accessToken.Token,
            accessToken.ExpiresAtUtc,
            refreshToken.Token,
            refreshToken.ExpiresAtUtc,
            isNewUser,
            user.IsOnboarded);
    }
}
