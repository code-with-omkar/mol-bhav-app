using MolBhav.Application.Abstractions.Data;
using MolBhav.Domain.Alerting;

namespace MolBhav.Application.Abstractions.Alerting;

public interface IAlertRuleRepository : IRepository<AlertRule, Guid>
{
    /// <summary>Every active rule for the product, evaluated in memory against <see cref="AlertRule.Matches"/> —
    /// the rule count per product is small enough that a DB-side filter on the full location tuple isn't worth it.</summary>
    Task<IReadOnlyList<AlertRule>> GetActiveByProductAsync(Guid productId, CancellationToken cancellationToken = default);

    /// <summary>Every rule the user owns, paused ones included (pausing must not free a slot) — checked against the free-tier capacity.</summary>
    Task<int> CountByUserAsync(Guid userId, CancellationToken cancellationToken = default);
}

public interface IAlertRepository : IRepository<Alert, Guid>
{
}

public interface IMarketOpportunityRepository : IRepository<MarketOpportunity, Guid>
{
    /// <summary>The (user, product) pairs that already have an opportunity on <paramref name="detectedOn"/> — the
    /// once-a-day limit, checked in one query for the whole scan.</summary>
    Task<IReadOnlySet<(Guid UserId, Guid ProductId)>> GetFoundOnAsync(DateOnly detectedOn, CancellationToken cancellationToken = default);

    /// <summary>The (user, product, price date) triples found since <paramref name="detectedSince"/>: a price that has
    /// not been updated since is not announced again every day.</summary>
    Task<IReadOnlySet<(Guid UserId, Guid ProductId, DateOnly PriceDate)>> GetSeenPricesAsync(
        DateOnly detectedSince, CancellationToken cancellationToken = default);
}
