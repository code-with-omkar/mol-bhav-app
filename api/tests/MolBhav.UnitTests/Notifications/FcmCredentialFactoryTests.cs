using System.Security.Cryptography;
using System.Text.Json;
using MolBhav.Infrastructure.Notifications;
using Xunit;

namespace MolBhav.UnitTests.Notifications;

public sealed class FcmCredentialFactoryTests
{
    [Fact]
    public void A_service_account_key_is_accepted()
    {
        using var rsa = RSA.Create(2048);
        var json = JsonSerializer.Serialize(new Dictionary<string, string>
        {
            ["type"] = "service_account",
            ["client_email"] = "push@example.iam.gserviceaccount.com",
            ["private_key"] = rsa.ExportPkcs8PrivateKeyPem(),
        });

        Assert.NotNull(FcmCredentialFactory.Create(json));
    }

    [Theory]
    [InlineData("{}")]
    [InlineData("not json secret-text")]
    [InlineData("""{"type":"service_account","client_email":"a@b.c","private_key":"secret-text"}""")]
    public void A_bad_key_is_refused_without_quoting_it(string json)
    {
        var error = Assert.Throws<InvalidOperationException>(() => FcmCredentialFactory.Create(json));

        Assert.Contains("ServiceAccountJson", error.Message, StringComparison.Ordinal);
        Assert.DoesNotContain("secret-text", error.ToString(), StringComparison.Ordinal);
    }
}
