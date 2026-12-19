namespace MolBhav.Application.Abstractions.Authentication;

/// <summary>
/// OTP login where the provider's widget sends and checks the code in the app, then gives the app a token this server
/// confirms with the provider. The server never sees the code.
/// </summary>
public interface IOtpWidget
{
    /// <summary>The deployment uses the widget for OTP login (the server's own code endpoints are then off).</summary>
    bool IsSelected { get; }

    /// <summary>Selected and fully configured.</summary>
    bool IsReady { get; }

    /// <summary>Identifies the widget to the app; null unless ready.</summary>
    string? WidgetId { get; }

    /// <summary>The widget's app token (made to be shipped to clients); null unless ready.</summary>
    string? TokenAuth { get; }

    /// <summary>
    /// The mobile number (digits with country code) the provider says was verified for this token; null when the
    /// token is not valid, was already used here, or names no number. Throws nothing for provider failures.
    /// </summary>
    Task<string?> VerifyAsync(string accessToken, CancellationToken cancellationToken = default);
}
