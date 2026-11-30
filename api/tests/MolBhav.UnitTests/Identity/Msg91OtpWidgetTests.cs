using System.Net;
using System.Text;
using Microsoft.Extensions.Logging.Abstractions;
using Microsoft.Extensions.Options;
using MolBhav.Infrastructure.Notifications;
using MolBhav.UnitTests.Billing;

namespace MolBhav.UnitTests.Identity;

/// <summary>The server trusts only what MSG91 confirms for a widget token.</summary>
public sealed class Msg91OtpWidgetTests
{
    private static readonly DateTimeOffset Now = new(2026, 11, 30, 6, 0, 0, TimeSpan.Zero);

    private sealed class Handler(string body, HttpStatusCode status = HttpStatusCode.OK) : HttpMessageHandler
    {
        public string? SentBody { get; private set; }

        protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
        {
            SentBody = await request.Content!.ReadAsStringAsync(cancellationToken);
            return new HttpResponseMessage(status) { Content = new StringContent(body, Encoding.UTF8, "application/json") };
        }
    }

    private static Msg91OtpWidget Widget(Handler handler, string authKey = "key")
    {
        var factory = Substitute.For<IHttpClientFactory>();
        factory.CreateClient(Arg.Any<string>())
            .Returns(_ => new HttpClient(handler, disposeHandler: false) { BaseAddress = new Uri("https://example.test") });
        var options = Options.Create(new Msg91Options { AuthKey = authKey, WidgetId = "widget", WidgetTokenAuth = "app-token" });
        return new Msg91OtpWidget(factory, options, new FixedTimeProvider(Now), NullLogger<Msg91OtpWidget>.Instance);
    }

    private static string TokenWith(string claims) =>
        "e30." + Convert.ToBase64String(Encoding.UTF8.GetBytes(claims)).TrimEnd('=').Replace('+', '-').Replace('/', '_') + ".sig";

    [Theory]
    [InlineData("""{"type":"success","message":"919876543210"}""")]
    [InlineData("""{"type":"success","data":{"mobile":"919876543210"}}""")]
    [InlineData("""{"type":"success","identifier":919876543210}""")]
    public async Task The_confirmed_number_is_returned(string body)
    {
        var handler = new Handler(body);

        Assert.Equal("919876543210", await Widget(handler).VerifyAsync("token-1"));
        Assert.Contains("access-token", handler.SentBody, StringComparison.Ordinal);
    }

    [Fact]
    public async Task The_number_can_come_from_the_confirmed_tokens_claims()
    {
        var widget = Widget(new Handler("""{"type":"success","message":"verified"}"""));

        Assert.Equal("919876543210", await widget.VerifyAsync(TokenWith("""{"identifier":"919876543210"}""")));
    }

    [Theory]
    [InlineData("""{"type":"error","message":"Access Token Unverified"}""", HttpStatusCode.OK)]
    [InlineData("""{"type":"success","message":"919876543210"}""", HttpStatusCode.Unauthorized)]
    [InlineData("""{"type":"success","message":"ok"}""", HttpStatusCode.OK)]
    [InlineData("not json", HttpStatusCode.OK)]
    public async Task Anything_else_is_refused(string body, HttpStatusCode status)
    {
        // A token claiming a number is worth nothing unless MSG91 confirms it.
        var widget = Widget(new Handler(body, status));
        var token = body.Contains("\"ok\"", StringComparison.Ordinal) ? "plain" : TokenWith("""{"identifier":"919876543210"}""");

        Assert.Null(await widget.VerifyAsync(token));
    }

    [Fact]
    public async Task A_token_works_only_once()
    {
        var widget = Widget(new Handler("""{"type":"success","message":"919876543210"}"""));

        Assert.NotNull(await widget.VerifyAsync("token-1"));
        Assert.Null(await widget.VerifyAsync("token-1"));
    }

    [Fact]
    public async Task Without_its_keys_the_widget_is_not_ready()
    {
        var widget = Widget(new Handler("{}"), authKey: "");

        Assert.False(widget.IsReady);
        Assert.Null(widget.TokenAuth);
        Assert.Null(await widget.VerifyAsync("token-1"));
    }
}