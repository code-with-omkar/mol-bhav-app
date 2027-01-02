using System.Net;
using Microsoft.Extensions.Options;
using MolBhav.Infrastructure.Support;

namespace MolBhav.Api.Setup;

/// <summary>
/// The public web pages: the privacy policy and account deletion an app store asks for, and the photo credits. English only.
/// The wording is a draft for the owner's review: it must match what the app really collects, so change it together
/// with the code.
/// </summary>
internal static class LegalPages
{
    private const string Updated = "23 December 2026";

    public static void MapLegalPages(this IEndpointRouteBuilder endpoints)
    {
        endpoints.MapGet("/privacy", (HttpContext context, IOptions<SupportOptions> support) =>
            Page(context, "MolBhav privacy policy", Privacy(support.Value.Email))).AllowAnonymous().ExcludeFromDescription();

        endpoints.MapGet("/account-deletion", (HttpContext context, IOptions<SupportOptions> support) =>
            Page(context, "Delete your MolBhav account", Deletion(support.Value.Email))).AllowAnonymous().ExcludeFromDescription();

        endpoints.MapGet("/photo-credits", (HttpContext context) =>
            Page(context, "MolBhav photo credits", PhotoCredits.Body, showUpdated: false)).AllowAnonymous().ExcludeFromDescription();
    }

    private static IResult Page(HttpContext context, string title, string body, bool showUpdated = true)
    {
        var updated = showUpdated ? $"<p class=\"updated\">Last updated: {Updated}</p>" : string.Empty;
        // The API's policy forbids everything; these pages need only their own style block.
        context.Response.Headers.ContentSecurityPolicy = "default-src 'none'; style-src 'unsafe-inline'; img-src data:; frame-ancestors 'none'";
        var html = $$"""
            <!doctype html>
            <html lang="en">
            <head>
              <meta charset="utf-8">
              <meta name="viewport" content="width=device-width, initial-scale=1">
              <title>{{title}}</title>
              <link rel="icon" type="image/png" href="{{LegalLogo.IconUri}}">
              <style>
                :root { --green: #1F6F4A; --green-dark: #14583A; --amber: #F2A62B; --navy: #14261F; --ink: #14261F; --muted: #5c6660; --line: #e3e7e3; --soft: #EEF6E2; --bg: #FBF8F1; }
                * { box-sizing: border-box; }
                body { margin: 0; font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif; line-height: 1.65; color: var(--ink); background: var(--bg); }
                header { background: var(--bg); border-bottom: 1px solid var(--line); }
                .bar { max-width: 46rem; margin: 0 auto; padding: .75rem 1rem; display: flex; align-items: center; justify-content: space-between; gap: 1rem; flex-wrap: wrap; }
                .brand img { display: block; height: 46px; width: auto; }
                nav { display: flex; gap: .5rem; flex-wrap: wrap; }
                nav a { color: var(--green-dark); text-decoration: none; font-size: .9rem; font-weight: 600; padding: .4rem .85rem; border-radius: 999px; border: 1px solid var(--line); background: #fff; }
                nav a:hover { background: var(--soft); border-color: var(--green); }
                main { max-width: 46rem; margin: 1.5rem auto; padding: 0 1rem 2rem; }
                .card { background: #fff; border: 1px solid var(--line); border-radius: 14px; padding: 1.5rem 1.25rem; box-shadow: 0 1px 2px rgba(20,38,31,.06), 0 4px 12px rgba(20,38,31,.06); }
                h1 { font-size: 1.6rem; line-height: 1.25; margin: 0 0 .25rem; color: var(--navy); }
                .updated { display: inline-block; margin: 0 0 1rem; padding: .15rem .6rem; font-size: .85rem; color: var(--green-dark); background: var(--soft); border-radius: 999px; }
                h2 { font-size: 1.1rem; margin: 1.75rem 0 .4rem; padding-left: .6rem; border-left: 4px solid var(--green); color: var(--navy); }
                p, li { font-size: 1rem; } ul, ol { padding-left: 1.3rem; } li { margin: .3rem 0; }
                a { color: var(--green-dark); }
                footer { max-width: 46rem; margin: 0 auto; padding: 0 1rem 2rem; font-size: .85rem; color: var(--muted); text-align: center; }
                @media (max-width: 480px) { .card { padding: 1.25rem 1rem; } .brand img { height: 38px; } }
              </style>
            </head>
            <body>
            <header><div class="bar">
              <a class="brand" href="/privacy"><img src="{{LegalLogo.DataUri}}" alt="MolBhav, Market &amp; Procurement Intelligence"></a>
              <nav><a href="/privacy">Privacy policy</a><a href="/account-deletion">Delete account</a><a href="/photo-credits">Photo credits</a></nav>
            </div></header>
            <main><div class="card">
            <h1>{{title}}</h1>
            {{updated}}
            {{body}}
            </div></main>
            <footer>&copy; JagTech &middot; MolBhav</footer>
            </body>
            </html>
            """;
        return Results.Content(html, "text/html; charset=utf-8");
    }

    private static string Mail(string email)
    {
        var safe = WebUtility.HtmlEncode(email);
        // The comments stop Cloudflare hiding the address behind a script, which this page's policy would block.
        return $"<!--email_off--><a href=\"mailto:{safe}\">{safe}</a><!--/email_off-->";
    }

    private static string Privacy(string email) => $"""
        <p>MolBhav shows market (mandi) prices and sends price alerts. It is run by JagTech.</p>

        <h2>Official sources and disclaimer</h2>
        <p>MolBhav is an independent app. It does not represent any government entity, and it is not affiliated with, endorsed by or run by one.</p>
        <p>Mandi prices shown in MolBhav come from public data published by the Government of India. Official sources:</p>
        <ul>
          <li>Agmarknet: <a href="https://agmarknet.gov.in">https://agmarknet.gov.in</a></li>
          <li>Open Government Data Platform India: <a href="https://www.data.gov.in">https://www.data.gov.in</a></li>
        </ul>

        <h2>What we collect</h2>
        <ul>
          <li><strong>Account:</strong> your mobile number, your name if you give it, and a protected (hashed) form of your password.</li>
          <li><strong>Google sign-in</strong>, if you use it: your Google account identifier and email address.</li>
          <li><strong>Profile:</strong> business type, state, district, language and the product categories you choose.</li>
          <li><strong>What you do in the app:</strong> watchlist, alerts, procurement requirements, reports, support messages and notification settings.</li>
          <li><strong>Device:</strong> a notification token, if you allow notifications, and technical records such as IP address and request logs.</li>
          <li><strong>Advertising:</strong> Google AdMob, our advertising partner, receives your device's advertising identifier, your approximate location (worked out from your IP address), your interactions with the app and crash and diagnostic information, to show and measure ads and keep them secure.</li>
        </ul>

        <h2>Why we use it</h2>
        <p>To sign you in, show prices for your area, send the alerts you ask for, answer support requests, show advertisements, and keep the service secure.</p>

        <h2>Who else handles it</h2>
        <ul>
          <li>MSG91, to send verification codes and messages.</li>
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