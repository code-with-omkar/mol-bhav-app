using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Application.Abstractions.Notifications;
using MolBhav.Domain.Common.Results;

namespace MolBhav.Application.Features.Identity.GetLoginMethods;

internal sealed class GetLoginMethodsQueryHandler(
    ILoginMethods loginMethods, IPasswordResetCodeSender passwordReset, IOtpWidget otpWidget)
    : IQueryHandler<GetLoginMethodsQuery, LoginMethodsResponse>
{
    public Task<Result<LoginMethodsResponse>> Handle(GetLoginMethodsQuery request, CancellationToken cancellationToken) =>
        Task.FromResult(Result.Success(new LoginMethodsResponse(
            loginMethods.OtpEnabled && (!otpWidget.IsSelected || otpWidget.IsReady),
            loginMethods.PasswordEnabled,
            loginMethods.GoogleEnabled,
            loginMethods.GoogleEnabled ? loginMethods.GoogleServerClientId : null,
            // "Forgot password" needs a way to prove the number: the widget, or a code the server sends.
            loginMethods.PasswordEnabled && (otpWidget.IsReady || passwordReset.IsEnabled),
            otpWidget.IsReady ? otpWidget.WidgetId : null,
            otpWidget.IsReady ? otpWidget.TokenAuth : null)));
}
