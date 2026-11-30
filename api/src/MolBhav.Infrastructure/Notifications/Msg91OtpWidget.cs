using System.Collections.Concurrent;
using System.Net.Http.Json;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using MolBhav.Application.Abstractions.Authentication;

namespace MolBhav.Infrastructure.Notifications;

/// <summary>Used when OTP login is not delivered by a widget.</summary>
internal sealed class NoOtpWidget : IOtpWidget
{
    public bool IsSelected => false;
    public bool IsReady => false;
    public string? WidgetId => null;
    public string? TokenAuth => null;
    public Task<string?> VerifyAsync(string accessToken, CancellationToken cancellationToken = default) =>
        Task.FromResult<string?>(null);
}

/// <summary>
/// Confirms an MSG91 OTP widget token (<c>POST /api/v5/widget/verifyAccessToken</c>) and reads the verified number.
/// </summary>
/// <remarks>
/// MSG91 does not publish the response's shape. Success is only <c>type: success</c>; the number is taken from the
/// answer, else from the claims of the token MSG91 has just confirmed. A token is accepted here once. Nothing secret
/// (key, token, full number) is logged.
/// </remarks>
internal sealed partial class Msg91OtpWidget(
    IHttpClientFactory httpClientFactory,
    IOptions<Msg91Options> options,
    TimeProvider timeProvider,
    ILogger<Msg91OtpWidget> logger) : IOtpWidget
{
    private static readonly Uri VerifyEndpoint = new("api/v5/widget/verifyAccessToken", UriKind.Relative);
    private static readonly string[] NumberFields = ["message", "mobile", "identifier", "phone", "mobileNumber"];
    private static readonly TimeSpan RememberUsed = TimeSpan.FromDays(1);

    private readonly ConcurrentDictionary<string, DateTimeOffset> _used = new(StringComparer.Ordinal);

    public bool IsSelected => true;

    public bool IsReady =>
        !string.IsNullOrWhiteSpace(options.Value.AuthKey)
        && !string.IsNullOrWhiteSpace(options.Value.WidgetId)
        && !string.IsNullOrWhiteSpace(options.Value.WidgetTokenAuth);

    public string? WidgetId => IsReady ? options.Value.WidgetId : null;

    public string? TokenAuth => IsReady ? options.Value.WidgetTokenAuth : null;

    public async Task<string?> VerifyAsync(string accessToken, CancellationToken cancellationToken = default)
    {
        if (!IsReady || string.IsNullOrWhiteSpace(accessToken))
        {
            return null;
        }

        var hash = Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(accessToken)));
        var now = timeProvider.GetUtcNow();
        foreach (var old in _used.Where(u => now - u.Value > RememberUsed).Select(u => u.Key).ToList())
        {
            _used.TryRemove(old, out _);
        }

        if (_used.ContainsKey(hash))
        {
            return null;
        }

        try
        {
            var client = httpClientFactory.CreateClient(Msg91OtpSender.HttpClientName);
            using var response = await client.PostAsync(
                VerifyEndpoint,
                JsonContent.Create(new Dictionary<string, string>
                {
                    ["authkey"] = options.Value.AuthKey,
                    ["access-token"] = accessToken,
                }),
                cancellationToken);
            var body = await response.Content.ReadAsStringAsync(cancellationToken);
            using var document = JsonDocument.Parse(body);
            var root = document.RootElement;

            if (!response.IsSuccessStatusCode || !IsSuccess(root))
            {
                LogRejected(logger, (int)response.StatusCode, Describe(root));
                return null;
            }

            var number = Number(root) ?? NumberFromToken(accessToken);
            if (number is null)
            {
                LogNoNumber(logger, FieldNames(root));
                return null;
            }

            return _used.TryAdd(hash, now) ? number : null;
        }
        catch (Exception exception) when (exception is HttpRequestException or JsonException or TaskCanceledException
                                          && !cancellationToken.IsCancellationRequested)
        {
            LogUnreachable(logger, exception.GetType().Name);
            return null;
        }
    }

    private static bool IsSuccess(JsonElement root) =>
        root.ValueKind == JsonValueKind.Object
        && root.TryGetProperty("type", out var type)
        && string.Equals(type.GetString(), "success", StringComparison.OrdinalIgnoreCase);

    /// <summary>The first field, here or one level down in <c>data</c>, that is a mobile number with its country code.</summary>
    private static string? Number(JsonElement element)
    {
        if (element.ValueKind != JsonValueKind.Object)
        {
            return null;
        }

        foreach (var field in NumberFields)
        {
            if (element.TryGetProperty(field, out var value))
            {
                var text = value.ValueKind == JsonValueKind.String ? value.GetString()
                    : value.ValueKind == JsonValueKind.Number ? value.GetRawText() : null;
                var digits = text?.Trim().TrimStart('+');
                if (digits is { Length: >= 11 and <= 15 } && digits.All(char.IsAsciiDigit))
                {
                    return digits;
                }
            }
        }

        return element.TryGetProperty("data", out var data) ? Number(data) : null;
    }

    private static string? NumberFromToken(string token)
    {
        var parts = token.Split('.');
        if (parts.Length != 3)
        {
            return null;
        }

        try
        {
            var payload = parts[1].Replace('-', '+').Replace('_', '/');
            payload = payload.PadRight(payload.Length + ((4 - (payload.Length % 4)) % 4), '=');
            using var document = JsonDocument.Parse(Convert.FromBase64String(payload));
            return Number(document.RootElement);
        }
        catch (Exception exception) when (exception is FormatException or JsonException)
        {
            return null;
        }
    }

    private static string FieldNames(JsonElement root) =>
        root.ValueKind == JsonValueKind.Object ? string.Join(",", root.EnumerateObject().Select(p => p.Name)) : root.ValueKind.ToString();

    private static string Describe(JsonElement root) =>
        root.ValueKind == JsonValueKind.Object && root.TryGetProperty("message", out var message)
            ? message.ToString()
            : FieldNames(root);

    [LoggerMessage(Level = LogLevel.Warning, Message = "MSG91 did not confirm a widget token (HTTP {StatusCode}): {Reason}")]
    private static partial void LogRejected(ILogger logger, int statusCode, string reason);

    [LoggerMessage(Level = LogLevel.Error, Message = "MSG91 confirmed a widget token but no mobile number was found. Response fields: {Fields}")]
    private static partial void LogNoNumber(ILogger logger, string fields);

    [LoggerMessage(Level = LogLevel.Error, Message = "MSG91 widget verification failed: {Failure}")]
    private static partial void LogUnreachable(ILogger logger, string failure);
}
