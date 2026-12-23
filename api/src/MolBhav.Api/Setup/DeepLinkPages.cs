using System.Text.RegularExpressions;

namespace MolBhav.Api.Setup;

/// <summary>
/// The public endpoints behind shared price links (<c>/p/{productId}</c>): the Android App Links association file
/// and the web page seen by someone without the app.
/// </summary>
internal static partial class DeepLinkPages
{
    public const string FingerprintsKey = "DeepLinks:AndroidSha256Fingerprints";

    private const string PackageName = "com.molbhav.mol_bhav";

    public static void MapDeepLinkPages(this IEndpointRouteBuilder endpoints)
    {
        endpoints.MapGet("/.well-known/assetlinks.json", (IConfiguration configuration) =>
        {
            var fingerprints = ParseFingerprints(configuration[FingerprintsKey]);
            return fingerprints.Length == 0 ? Results.NotFound() : Results.Json(AssetLinks(fingerprints));
        }).AllowAnonymous().ExcludeFromDescription();

        // Nothing from the URL is echoed into the page.
        endpoints.MapGet("/p/{productId}", () => Results.Content(
            $"""
            <!doctype html>
            <html lang="en">
            <head>
              <meta charset="utf-8">
              <meta name="viewport" content="width=device-width, initial-scale=1">
              <title>MolBhav</title>
            </head>
            <body>
              <h1>MolBhav</h1>
              <p><a href="https://play.google.com/store/apps/details?id={PackageName}">Get the app on Google Play</a></p>
            </body>
            </html>
            """,
            "text/html; charset=utf-8")).AllowAnonymous().ExcludeFromDescription();
    }

    /// <summary>Comma-separated SHA-256 certificate fingerprints; anything malformed is dropped.</summary>
    internal static string[] ParseFingerprints(string? value) =>
        (value ?? string.Empty)
            .Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
            .Where(f => Sha256Fingerprint().IsMatch(f))
            .Select(f => f.ToUpperInvariant())
            .ToArray();

    internal static AssetLinkStatement[] AssetLinks(string[] fingerprints) =>
    [
        new(
            ["delegate_permission/common.handle_all_urls"],
            new AssetLinkTarget("android_app", PackageName, fingerprints)),
    ];

    [GeneratedRegex("^[0-9A-Fa-f]{2}(:[0-9A-Fa-f]{2}){31}$")]
    private static partial Regex Sha256Fingerprint();
}

internal sealed record AssetLinkStatement(
    [property: System.Text.Json.Serialization.JsonPropertyName("relation")] string[] Relation,
    [property: System.Text.Json.Serialization.JsonPropertyName("target")] AssetLinkTarget Target);

internal sealed record AssetLinkTarget(
    [property: System.Text.Json.Serialization.JsonPropertyName("namespace")] string Namespace,
    [property: System.Text.Json.Serialization.JsonPropertyName("package_name")] string PackageName,
    [property: System.Text.Json.Serialization.JsonPropertyName("sha256_cert_fingerprints")] string[] Sha256CertFingerprints);
