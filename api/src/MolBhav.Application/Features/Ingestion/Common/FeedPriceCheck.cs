using MolBhav.Application.Abstractions.Ingestion;

namespace MolBhav.Application.Features.Ingestion.Common;

/// <summary>
/// Feeds carry typing mistakes (a quintal of onion for Rs 0.01, or one zero too many). A price more than ten times
/// above or below the middle price of the same product in the same batch is not stored. A product with only a few rows
/// in the batch is not judged: there is nothing dependable to compare with.
/// </summary>
internal static class FeedPriceCheck
{
    public const int MinRowsToJudge = 5;
    private const decimal Furthest = 10m;

    public static Dictionary<(string Product, string? Unit), decimal> MiddlePrices(IEnumerable<IngestedPriceRecord> rows) =>
        rows.GroupBy(r => (r.ProductCode, r.QuotedUnitCode))
            .Where(g => g.Count() >= MinRowsToJudge)
            .ToDictionary(g => (g.Key.ProductCode, g.Key.QuotedUnitCode), g => Middle(g.Select(r => r.ModalPrice)));

    public static bool IsPlausible(decimal price, decimal reference) =>
        price >= reference / Furthest && price <= reference * Furthest;

    private static decimal Middle(IEnumerable<decimal> prices)
    {
        var ordered = prices.Order().ToList();
        var half = ordered.Count / 2;
        return ordered.Count % 2 == 1 ? ordered[half] : (ordered[half - 1] + ordered[half]) / 2m;
    }
}
