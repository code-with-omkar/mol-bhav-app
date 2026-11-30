using System.Net.Http.Json;
using System.Text.Json;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Abstractions.Notifications;
using MolBhav.Domain.Notification;

namespace MolBhav.Infrastructure.Notifications;

/// <summary>Sends WhatsApp template messages to the user's registered mobile through MSG91.</summary>
/// <remarks>
/// The request follows MSG91's published sample (<c>whatsapp-outbound-message/bulk</c>). MSG91 does not publish the
/// response's shape, so a 2xx JSON answer counts as accepted unless it reports an error. Confirm with a real send.
/// </remarks>
internal sealed partial class Msg91WhatsAppSender(
    IHttpClientFactory httpClientFactory,
    IOptions<Msg91WhatsAppOptions> options,
    IUserRepository users,
    ILogger<Msg91WhatsAppSender> logger) : INotificationSender
{
    public const string HttpClientName = "msg91-whatsapp";

    private static readonly Uri SendEndpoint =
        new("api/v5/whatsapp/whatsapp-outbound-message/bulk/", UriKind.Relative);

    public async Task<bool> SendAsync(NotificationMessage notification, CancellationToken cancellationToken = default)
    {
        ArgumentNullException.ThrowIfNull(notification);

        var opts = options.Value;
        var user = await users.GetByIdAsync(notification.UserId, cancellationToken);
        if (user is null)
        {
            LogUserNotFound(logger, notification.UserId);
            return false;
        }

        var client = httpClientFactory.CreateClient(HttpClientName);
        using var request = new HttpRequestMessage(HttpMethod.Post, SendEndpoint)
        {
            Content = JsonContent.Create(Payload(opts, user.PhoneNumber.Value.TrimStart('+'), notification)),
        };
        request.Headers.Add("authkey", opts.AuthKey);

        using var response = await client.SendAsync(request, cancellationToken);
        var body = await response.Content.ReadAsStringAsync(cancellationToken);
        if (!response.IsSuccessStatusCode || !TryReadAccepted(body, out var requestId))
        {
            throw new NotificationDeliveryException("MSG91 WhatsApp", (int)response.StatusCode, body);
        }

        if (!string.IsNullOrWhiteSpace(requestId))
        {
            notification.AttachProviderMessageId(requestId);
        }

        LogSent(logger, notification.Id, notification.UserId, requestId ?? "?");
        return true;
    }

    private static object Payload(Msg91WhatsAppOptions opts, string to, NotificationMessage notification)
    {
        string[] values = opts.BodyParameterCount switch
        {
            <= 0 => [],
            1 => [$"{notification.Title}: {notification.Body}"],
            _ => [notification.Title, notification.Body],
        };

        var components = values
            .Select((value, index) => (value, index))
            .ToDictionary(
                v => $"body_{v.index + 1}",
                v => new { type = "text", value = WhatsAppCloudSender.Clean(v.value) });

        var template = new Dictionary<string, object>
        {
            ["name"] = opts.TemplateName,
            ["language"] = new { code = opts.TemplateLanguage, policy = "deterministic" },
            ["to_and_components"] = new[] { new { to = new[] { to }, components } },
        };

        if (!string.IsNullOrWhiteSpace(opts.Namespace))
        {
            template["namespace"] = opts.Namespace;
        }

        return new
        {
            integrated_number = opts.IntegratedNumber.Trim().TrimStart('+'),
            content_type = "template",
            payload = new { messaging_product = "whatsapp", type = "template", template },
        };
    }

    private static bool TryReadAccepted(string body, out string? requestId)
    {
        requestId = null;
        try
        {
            using var document = JsonDocument.Parse(body);
            var root = document.RootElement;
            if (root.ValueKind != JsonValueKind.Object
                || (root.TryGetProperty("hasError", out var hasError) && hasError.ValueKind == JsonValueKind.True)
                || IsFailure(root, "status")
                || IsFailure(root, "type"))
            {
                return false;
            }

            if (root.TryGetProperty("request_id", out var id) && id.ValueKind == JsonValueKind.String)
            {
                requestId = id.GetString();
            }

            return true;
        }
        catch (JsonException)
        {
            return false;
        }
    }

    private static bool IsFailure(JsonElement root, string field) =>
        root.TryGetProperty(field, out var value)
        && value.ValueKind == JsonValueKind.String
        && value.GetString()?.ToUpperInvariant() is "FAIL" or "FAILED" or "ERROR";

    [LoggerMessage(Level = LogLevel.Warning, Message = "MSG91 WhatsApp sender: user {UserId} not found — message skipped.")]
    private static partial void LogUserNotFound(ILogger logger, Guid userId);

    [LoggerMessage(
        Level = LogLevel.Information,
        Message = "WhatsApp message {NotificationId} accepted by MSG91 for user {UserId}: request {RequestId}.")]
    private static partial void LogSent(ILogger logger, Guid notificationId, Guid userId, string requestId);
}
