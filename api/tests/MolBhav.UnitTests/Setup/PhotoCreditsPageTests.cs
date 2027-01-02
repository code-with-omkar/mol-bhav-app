using System.Text.Json;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Hosting;
using Microsoft.Extensions.DependencyInjection;
using MolBhav.Api.Setup;
using MolBhav.Infrastructure.Support;

namespace MolBhav.UnitTests.Setup;

public sealed class PhotoCreditsPageTests
{
    [Fact]
    public async Task The_page_lists_every_picture_the_app_credits()
    {
        var builder = WebApplication.CreateSlimBuilder();
        builder.WebHost.UseUrls("http://127.0.0.1:0");
        builder.Services.Configure<SupportOptions>(_ => { });
        await using var app = builder.Build();
        app.MapLegalPages();
        await app.StartAsync();

        using var client = new HttpClient { BaseAddress = new Uri(app.Urls.First()) };
        var html = await client.GetStringAsync(new Uri("/photo-credits", UriKind.Relative));

        using var credits = JsonDocument.Parse(await File.ReadAllTextAsync(AppCreditsPath()));
        Assert.Equal(credits.RootElement.GetArrayLength(), html.Split("<li>").Length - 1);
        Assert.Contains("MolBhav photo credits", html, StringComparison.Ordinal);
    }

    private static string AppCreditsPath()
    {
        for (var folder = new DirectoryInfo(AppContext.BaseDirectory); folder is not null; folder = folder.Parent)
        {
            var path = Path.Combine(folder.FullName, "app", "assets", "products", "credits.json");
            if (File.Exists(path))
            {
                return path;
            }
        }

        throw new FileNotFoundException("app/assets/products/credits.json was not found above the test folder.");
    }
}
