using System.Net;
using System.Text;
using System.Text.Json;
using Microsoft.Extensions.Logging.Abstractions;
using Microsoft.Extensions.Options;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Domain.Identity;
using MolBhav.Domain.Notification;
using MolBhav.Domain.SharedKernel;
using MolBhav.Infrastructure.Notifications;

namespace MolBhav.UnitTests.Identity;

public sealed class Msg91WhatsAppSenderTests
{
    private sealed class Handler(string body, HttpStatusCode status) : HttpMessageHandler
    {
        public string? SentBody { get; private set; }

        public string? AuthKey { get; private set; }

        protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
        {
            AuthKey = request.Headers.GetValues("authkey").Single();
            SentBody = await request.Content!.ReadAsStringAsync(cancellationToken);
            return new HttpResponseMessage(status) { Content = new StringContent(body, Encoding.UTF8, "application/json") };
        }
    }

    private static readonly User Farmer =
        User.Register(PhoneNumber.Create("+919876543210").Value);

    private static Msg91WhatsAppSender Sender(Handler handler, string ns = "")
    {
        var factory = Substitute.For<IHttpClientFactory>();
        factory.CreateClient(Arg.Any<string>())
            .Returns(_ => new HttpClient(handler, disposeHandler: false) { BaseAddress = new Uri("https://example.test") });
        var users = Substitute.For<IUserRepository>();
        users.GetByIdAsync(Farmer.Id, Arg.Any<CancellationToken>()).Returns(Farmer);
        var options = Options.Create(new Msg91WhatsAppOptions
        {
            AuthKey = "key",
            IntegratedNumber = "+911234567890",
            Namespace = ns,
        });
        return new Msg91WhatsAppSender(factory, options, users, NullLogger<Msg91WhatsAppSender>.Instance);
    }

    private static NotificationMessage Alert() =>
        NotificationMessage.Create(Farmer.Id, NotificationChannel.WhatsApp, "Price alert triggered", "Price dropped\nnow 20").Value;

    [Fact]
    public async Task The_template_is_sent_to_the_users_number()
    {
        var handler = new Handler("""{"status":"success","hasError":false,"request_id":"req-1"}""", HttpStatusCode.OK);
        var alert = Alert();

        Assert.True(await Sender(handler).SendAsync(alert));

        Assert.Equal("key", handler.AuthKey);
        Assert.Equal("req-1", alert.ProviderMessageId);
        using var sent = JsonDocument.Parse(handler.SentBody!);
        Assert.Equal("911234567890", sent.RootElement.GetProperty("integrated_number").GetString());
        var template = sent.RootElement.GetProperty("payload").GetProperty("template");
        Assert.Equal("molbhav_alert", template.GetProperty("name").GetString());
        Assert.False(template.TryGetProperty("namespace", out _));
        var target = template.GetProperty("to_and_components")[0];
        Assert.Equal("919876543210", target.GetProperty("to")[0].GetString());
        var components = target.GetProperty("components");
        Assert.Equal("Price alert triggered", components.GetProperty("body_1").GetProperty("value").GetString());
        Assert.Equal("Price dropped now 20", components.GetProperty("body_2").GetProperty("value").GetString());
    }

    [Fact]
    public async Task A_namespace_is_sent_when_set()
    {
        var handler = new Handler("""{"status":"success"}""", HttpStatusCode.OK);

        await Sender(handler, "space").SendAsync(Alert());

        Assert.Contains("\"namespace\":\"space\"", handler.SentBody, StringComparison.Ordinal);
    }

    [Theory]
    [InlineData("""{"status":"success"}""", HttpStatusCode.Unauthorized)]
    [InlineData("""{"status":"fail","errors":"template not found"}""", HttpStatusCode.OK)]
    [InlineData("""{"hasError":true}""", HttpStatusCode.OK)]
    [InlineData("""{"type":"error","message":"IP not allowed"}""", HttpStatusCode.OK)]
    [InlineData("<html></html>", HttpStatusCode.OK)]
    public async Task A_refusal_is_a_delivery_failure(string body, HttpStatusCode status)
    {
        var sender = Sender(new Handler(body, status));

        await Assert.ThrowsAsync<NotificationDeliveryException>(() => sender.SendAsync(Alert()));
    }
}
