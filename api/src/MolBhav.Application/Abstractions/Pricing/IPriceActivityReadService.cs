namespace MolBhav.Application.Abstractions.Pricing;

/// <summary>How much price data arrived recently; shown on Home so users can see the data is alive.</summary>
public interface IPriceActivityReadService
{
    /// <summary>Non-voided prices dated <paramref name="date"/>.</summary>
    Task<int> CountPricesDatedAsync(DateOnly date, CancellationToken cancellationToken = default);
}
