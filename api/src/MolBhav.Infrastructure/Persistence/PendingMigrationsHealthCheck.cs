using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Diagnostics.HealthChecks;

namespace MolBhav.Infrastructure.Persistence;

/// <summary>
/// Not ready while the database lacks migrations this build expects: connecting is not enough when tables are missing.
/// </summary>
internal sealed class PendingMigrationsHealthCheck(MolBhavDbContext dbContext) : IHealthCheck
{
    public async Task<HealthCheckResult> CheckHealthAsync(HealthCheckContext context, CancellationToken cancellationToken = default)
    {
        var pending = (await dbContext.Database.GetPendingMigrationsAsync(cancellationToken)).Count();
        return pending == 0
            ? HealthCheckResult.Healthy()
            : new HealthCheckResult(context.Registration.FailureStatus, $"{pending} database migration(s) not applied.");
    }
}