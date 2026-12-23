using System.Text.Json;
using MolBhav.Api.Setup;

namespace MolBhav.UnitTests.Api;

public sealed class DeepLinkPagesTests
{
    private static readonly string Fingerprint = string.Join(':', Enumerable.Repeat("AB", 32));

    [Theory]
    [InlineData(null)]
    [InlineData("")]
    [InlineData("AA:BB")]
    [InlineData("not-a-fingerprint")]
    public void ParseFingerprints_WithoutAValidValue_IsEmpty(string? value) =>
        Assert.Empty(DeepLinkPages.ParseFingerprints(value));

    [Fact]
    public void ParseFingerprints_KeepsValidEntriesInUpperCase()
    {
        var value = $" {Fingerprint.ToLowerInvariant()} , junk, {Fingerprint}";

        Assert.Equal([Fingerprint, Fingerprint], DeepLinkPages.ParseFingerprints(value));
    }

    [Fact]
    public void AssetLinks_SerialiseWithAndroidPropertyNames()
    {
        var json = JsonSerializer.Serialize(DeepLinkPages.AssetLinks([Fingerprint]));

        Assert.Contains("\"package_name\":\"com.molbhav.mol_bhav\"", json, StringComparison.Ordinal);
        Assert.Contains("\"namespace\":\"android_app\"", json, StringComparison.Ordinal);
        Assert.Contains("\"sha256_cert_fingerprints\":[", json, StringComparison.Ordinal);
    }
}
