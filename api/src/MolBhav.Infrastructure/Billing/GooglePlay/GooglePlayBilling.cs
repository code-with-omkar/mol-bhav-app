using System.Globalization;
using System.Net;
using System.Net.Http.Headers;
using System.Text.Json;
using Google.Apis.Auth.OAuth2;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using MolBhav.Application.Abstractions.Billing;
using MolBhav.Infrastructure.Notifications;

namespace MolBhav.Infrastructure.Billing.GooglePlay;

/// <summary>Google Play Developer API (subscriptionsv2). Never logs purchase tokens or Google's response bodies.</summary>
internal sealed partial class GooglePlayBilling(
    IHttpClientFactory httpClientFactory,
    IOptions<GooglePlayOptions> options,
    IOptions<FcmCredentialOptions> credentialOptions,
    ILogger<GooglePlayBilling> logger) : IGooglePlayBilling
{
    public const string HttpClientName = "google-play";

    private const string Scope = "https://www.googleapis.com/auth/androidpublisher";

    private readonly GooglePlayOptions _options = options.Value;
    private readonly Lazy<GoogleCredential?> _credential = new(() =>
        string.IsNullOrWhiteSpace(credentialOptions.Value.ServiceAccountJson)
            ? null
            : FcmCredentialFactory.Create(credentialOptions.Value.ServiceAccountJson).CreateScoped(Scope));

    public bool IsConfigured =>
        !string.IsNullOrWhiteSpace(_options.PackageName)
        && _options.Products.Count > 0
        && _credential.Value is not null;

    public string? ResolvePlanCode(string productId, string? basePlanId)
    {
        var exact = _options.Products.FirstOrDefault(p =>
            string.Equals(p.ProductId, productId, StringComparison.Ordinal)
            && string.Equals(p.BasePlanId, basePlanId, StringComparison.Ordinal));
        if (exact is not null)
        {
            return exact.PlanCode;
        }

        return _options.Products.FirstOrDefault(p =>
            string.Equals(p.ProductId, productId, StringComparison.Ordinal) && string.IsNullOrEmpty(p.BasePlanId))?.PlanCode;
    }

    public (string ProductId, string? BasePlanId)? ProductForPlan(string planCode)
    {
        var product = _options.Products.FirstOrDefault(p => string.Equals(p.PlanCode, planCode, StringComparison.Ordinal));
        return product is null
            ? null
            : (product.ProductId, string.IsNullOrEmpty(product.BasePlanId) ? null : product.BasePlanId);
    }

    public async Task<GooglePlayLookup> GetPurchaseAsync(string purchaseToken, CancellationToken cancellationToken = default)
    {
        ArgumentException.ThrowIfNullOrWhiteSpace(purchaseToken);

        try
        {
            using var request = await NewRequestAsync(
                HttpMethod.Get,
                $"androidpublisher/v3/applications/{Uri.EscapeDataString(_options.PackageName)}/purchases/subscriptionsv2/tokens/{Uri.EscapeDataString(purchaseToken)}",
                cancellationToken);
            using var response = await httpClientFactory.CreateClient(HttpClientName).SendAsync(request, cancellationToken);

            // 400/404/410: Google does not know this token (made up, or too old to look up).
            if (response.StatusCode is HttpStatusCode.NotFound or HttpStatusCode.BadRequest or HttpStatusCode.Gone)
            {
                return new GooglePlayLookup(null);
            }

            if (!response.IsSuccessStatusCode)
            {
                LogLookupRejected(logger, (int)response.StatusCode);
                return new GooglePlayLookup(null, Unavailable: true);
            }

            await using var body = await response.Content.ReadAsStreamAsync(cancellationToken);
            using var json = await JsonDocument.ParseAsync(body, cancellationToken: cancellationToken);
            return new GooglePlayLookup(Parse(json.RootElement));
        }
        // Network errors, resilience timeouts, a bad key, or an unexpected body all mean "could not check".
        catch (Exception ex) when (ex is not OperationCanceledException || !cancellationToken.IsCancellationRequested)
        {
            LogLookupFailed(logger, ex.GetType().Name);
            return new GooglePlayLookup(null, Unavailable: true);
        }
    }

    public async Task<bool> AcknowledgeAsync(string productId, string purchaseToken, CancellationToken cancellationToken = default)
    {
        try
        {
            using var request = await NewRequestAsync(
                HttpMethod.Post,
                $"androidpublisher/v3/applications/{Uri.EscapeDataString(_options.PackageName)}/purchases/subscriptions/{Uri.EscapeDataString(productId)}/tokens/{Uri.EscapeDataString(purchaseToken)}:acknowledge",
                cancellationToken);
            request.Content = new StringContent("{}", System.Text.Encoding.UTF8, "application/json");
            using var response = await httpClientFactory.CreateClient(HttpClientName).SendAsync(request, cancellationToken);

            if (!response.IsSuccessStatusCode)
            {
                LogAcknowledgeRejected(logger, (int)response.StatusCode);
            }

            return response.IsSuccessStatusCode;
        }
        catch (Exception ex) when (ex is not OperationCanceledException || !cancellationToken.IsCancellationRequested)
        {
            LogLookupFailed(logger, ex.GetType().Name);
            return false;
        }
    }

    private async Task<HttpRequestMessage> NewRequestAsync(HttpMethod method, string path, CancellationToken cancellationToken)
    {
        var credential = _credential.Value ?? throw new InvalidOperationException("Google Play is not configured.");
        var accessToken = await ((ITokenAccess)credential).GetAccessTokenForRequestAsync(cancellationToken: cancellationToken);

        var request = new HttpRequestMessage(method, path);
        request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", accessToken);
        return request;
    }

    private static GooglePlayPurchase? Parse(JsonElement root)
    {
        if (!root.TryGetProperty("lineItems", out var lineItems) || lineItems.GetArrayLength() == 0)
        {
            return null;
        }

        // A purchase can hold several products; MolBhav sells one, so the first line is the subscription.
        var line = lineItems[0];
        var productId = line.GetProperty("productId").GetString();
        if (string.IsNullOrEmpty(productId) || !line.TryGetProperty("expiryTime", out var expiryText))
        {
            return null;
        }

        var expiresAt = DateTimeOffset.Parse(expiryText.GetString()!, CultureInfo.InvariantCulture, DateTimeStyles.AssumeUniversal);

        var state = root.TryGetProperty("subscriptionState", out var stateText) ? stateText.GetString() : null;
        var stateEntitles = state is "SUBSCRIPTION_STATE_ACTIVE" or "SUBSCRIPTION_STATE_CANCELED" or "SUBSCRIPTION_STATE_IN_GRACE_PERIOD";

        var basePlanId = line.TryGetProperty("offerDetails", out var offer) && offer.TryGetProperty("basePlanId", out var basePlan)
            ? basePlan.GetString()
            : null;

        var autoRenewing = line.TryGetProperty("autoRenewingPlan", out var plan)
            && plan.TryGetProperty("autoRenewEnabled", out var renew)
            && renew.ValueKind == JsonValueKind.True;

        string? accountId = null;
        if (root.TryGetProperty("externalAccountIdentifiers", out var ids)
            && ids.TryGetProperty("obfuscatedExternalAccountId", out var obfuscated))
        {
            accountId = obfuscated.GetString();
        }

        var ackPending = root.TryGetProperty("acknowledgementState", out var ack)
            && ack.GetString() == "ACKNOWLEDGEMENT_STATE_PENDING";

        return new GooglePlayPurchase(
            productId, basePlanId, stateEntitles && expiresAt > DateTimeOffset.UtcNow, expiresAt, autoRenewing, accountId, ackPending);
    }

    [LoggerMessage(Level = LogLevel.Warning, Message = "Google Play rejected a purchase lookup with HTTP {StatusCode}.")]
    private static partial void LogLookupRejected(ILogger logger, int statusCode);

    [LoggerMessage(Level = LogLevel.Warning, Message = "Google Play purchase request failed: {ErrorType}.")]
    private static partial void LogLookupFailed(ILogger logger, string errorType);

    [LoggerMessage(Level = LogLevel.Warning, Message = "Google Play rejected an acknowledgement with HTTP {StatusCode}.")]
    private static partial void LogAcknowledgeRejected(ILogger logger, int statusCode);
}
