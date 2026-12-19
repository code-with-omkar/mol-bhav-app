namespace MolBhav.Infrastructure.Reporting;

/// <summary>The brand mark drawn at the top of PDF reports, read once from the assembly.</summary>
internal static class ReportLogo
{
    private const string ResourceName = "MolBhav.Assets.molbhav_mark.png";

    private static readonly Lazy<byte[]> Bytes = new(Load, LazyThreadSafetyMode.ExecutionAndPublication);

    public static byte[] Png => Bytes.Value;

    private static byte[] Load()
    {
        using var stream = typeof(ReportLogo).Assembly.GetManifestResourceStream(ResourceName)
            ?? throw new InvalidOperationException($"Embedded logo '{ResourceName}' is missing.");
        using var memory = new MemoryStream();
        stream.CopyTo(memory);
        return memory.ToArray();
    }
}
