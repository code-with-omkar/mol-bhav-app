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
            loginMethods.PasswordEnabled && passwordReset.IsEnabled,
            loginMethods.OtpEnabled && otpWidget.IsReady ? otpWidget.WidgetId : null,
            loginMethods.OtpEnabled && otpWidget.IsReady ? otpWidget.TokenAuth : null)));
}
