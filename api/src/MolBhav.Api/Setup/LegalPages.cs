using System.Net;
using Microsoft.Extensions.Options;
using MolBhav.Infrastructure.Support;

namespace MolBhav.Api.Setup;

/// <summary>
/// The two public web pages an app store asks for: the privacy policy and how to delete an account. English only.
/// The wording is a draft for the owner's review: it must match what the app really collects, so change it together
/// with the code.
/// </summary>
internal static class LegalPages
{
    private const string Updated = "30 November 2026";

    public static void MapLegalPages(this IEndpointRouteBuilder endpoints)
    {
        endpoints.MapGet("/privacy", (HttpContext context, IOptions<SupportOptions> support) =>
            Page(context, "MolBhav privacy policy", Privacy(support.Value.Email))).AllowAnonymous().ExcludeFromDescription();

        endpoints.MapGet("/account-deletion", (HttpContext context, IOptions<SupportOptions> support) =>
            Page(context, "Delete your MolBhav account", Deletion(support.Value.Email))).AllowAnonymous().ExcludeFromDescription();
    }

    private static IResult Page(HttpContext context, string title, string body)
    {
        // The API's policy forbids everything; these pages need only their own style block.
        context.Response.Headers.ContentSecurityPolicy = "default-src 'none'; style-src 'unsafe-inline'; frame-ancestors 'none'";
        var html = $$"""
            <!doctype html>
            <html lang="en">
            <head>
              <meta charset="utf-8">
              <meta name="viewport" content="width=device-width, initial-scale=1">
              <title>{{title}}</title>
              <style>
                body { font-family: system-ui, sans-serif; line-height: 1.6; max-width: 42rem; margin: 0 auto; padding: 1.5rem 1rem; color: #1b1f24; background: #fff; }
                h1 { font-size: 1.5rem; } h2 { font-size: 1.15rem; margin-top: 2rem; }
              </style>
            </head>
            <body>
            <h1>{{title}}</h1>
            <p>Last updated: {{Updated}}</p>
            {{body}}
            </body>
            </html>
            """;
        return Results.Content(html, "text/html; charset=utf-8");
    }

    private static string Mail(string email)
    {
        var safe = WebUtility.HtmlEncode(email);
        return $"<a href=\"mailto:{safe}\">{safe}</a>";
    }

    private static string Privacy(string email) => $"""
        <p>MolBhav shows market (mandi) prices and sends price alerts. It is run by JagTech.</p>

        <h2>What we collect</h2>
        <ul>
          <li><strong>Account:</strong> your mobile number, your name if you give it, and a protected (hashed) form of your password.</li>
          <li><strong>Google sign-in</strong>, if you use it: your Google account identifier and email address.</li>
          <li><strong>Profile:</strong> business type, state, district, language and the product categories you choose.</li>
          <li><strong>What you do in the app:</strong> watchlist, alerts, procurement requirements, reports, support messages and notification settings.</li>
          <li><strong>Device:</strong> a notification token, if you allow notifications, and technical records such as IP address and request logs.</li>
          <li><strong>Location:</strong> approximate location, only if you allow it, to suggest nearby markets.</li>
          <li><strong>Advertising:</strong> the advertising partner may read your device's advertising identifier to show ads.</li>
        </ul>

        <h2>Why we use it</h2>
        <p>To sign you in, show prices for your area, send the alerts you ask for, answer support requests, show advertisements, and keep the service secure.</p>

        <h2>Who else handles it</h2>
        <ul>
          <li>MSG91, to send verification codes and messages.</li>
          <li>Meta (WhatsApp), if you turn on WhatsApp alerts.</li>
          <li>Google, for sign-in, notifications and advertising.</li>
          <li>Our hosting provider.</li>
          <li>A payment provider, once paid plans are offered.</li>
        </ul>
        <p>We do not sell your personal information.</p>

        <h2>How long we keep it</h2>
        <p>While your account exists. Deleting the account removes your account and the information linked to it. Copies in backups disappear as the backups expire, and records the law requires us to keep may be retained.</p>

        <h2>Your choices</h2>
        <p>You can change your profile and notification settings in the app, withdraw permissions in your phone's settings, and <a href="/account-deletion">delete your account</a>.</p>

        <h2>Children</h2>
        <p>MolBhav is not meant for children under 18.</p>

        <h2>Contact</h2>
        <p>Questions or complaints: {Mail(email)}.</p>
        """;

    private static string Deletion(string email) => $"""
        <h2>In the app</h2>
        <ol>
          <li>Open MolBhav and sign in.</li>
          <li>Go to <strong>More</strong>, then <strong>Delete account</strong>.</li>
          <li>Enter your password if asked, and confirm.</li>
        </ol>

        <h2>Without the app</h2>
        <p>Email {Mail(email)} with the subject <strong>Delete my account</strong> and the mobile number of the account. We confirm that the number is yours before deleting it, and reply when it is done.</p>

        <h2>What is deleted</h2>
        <p>Your account, profile, sign-in details, watchlist, alerts, reports, support messages and notification tokens. This cannot be undone.</p>
        <p>Backup copies disappear as the backups expire, and records the law requires us to keep may be retained.</p>

        <p><a href="/privacy">Privacy policy</a></p>
        """;
}