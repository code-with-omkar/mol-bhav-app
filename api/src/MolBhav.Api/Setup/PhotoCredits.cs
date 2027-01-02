using System.Net;
using System.Text;
using System.Text.Json;

namespace MolBhav.Api.Setup;

/// <summary>
/// The list on the photo credits page, which the licences of the app's product pictures require.
/// PhotoCredits.json is a copy of app/assets/products/credits.json: copy it again when the pictures change.
/// </summary>
internal static class PhotoCredits
{
    private static readonly Lazy<string> Html = new(Build);

    public static string Body => Html.Value;

    private static string Build()
    {
        using var stream = typeof(PhotoCredits).Assembly.GetManifestResourceStream("MolBhav.PhotoCredits.json")
            ?? throw new InvalidOperationException("PhotoCredits.json is not embedded.");
        using var credits = JsonDocument.Parse(stream);

        var html = new StringBuilder("<p>Some product photos in MolBhav are from Wikimedia Commons. We cropped and resized them. "
            + "Each entry links to the original photo and its licence.</p>\n<ul>\n");

        foreach (var credit in credits.RootElement.EnumerateArray())
        {
            var name = Path.GetFileNameWithoutExtension(Text(credit, "file")).Replace('-', ' ');
            var licence = Text(credit, "licenceUrl") is { Length: > 0 } url
                ? Link(url, Text(credit, "licence"))
                : WebUtility.HtmlEncode(Text(credit, "licence"));

            html.Append("<li><strong>").Append(WebUtility.HtmlEncode(char.ToUpperInvariant(name[0]) + name[1..]))
                .Append(":</strong> ").Append(Link(Text(credit, "source"), Text(credit, "title")))
                .Append(" by ").Append(WebUtility.HtmlEncode(Text(credit, "author")))
                .Append(", ").Append(licence).Append("</li>\n");
        }

        return html.Append("</ul>").ToString();
    }

    private static string Text(JsonElement credit, string property) =>
        credit.TryGetProperty(property, out var value) ? value.GetString() ?? string.Empty : string.Empty;

    private static string Link(string url, string text) =>
        $"<a href=\"{WebUtility.HtmlEncode(url)}\" rel=\"noopener\">{WebUtility.HtmlEncode(text)}</a>";
}
