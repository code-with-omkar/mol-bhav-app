using Dapper;
using MolBhav.Application.Abstractions.Pricing;
using MolBhav.Infrastructure.Persistence.Configurations.Pricing;

namespace MolBhav.Infrastructure.Persistence.Read.Pricing;

internal sealed class PriceActivityReadService(IDbConnectionFactory connectionFactory) : IPriceActivityReadService
{
    private const string PriceRecords = Schemas.Pricing + "." + PriceRecordConfiguration.TableName;

    private const string CountSql = $"""
        SELECT COUNT(*)::int
        FROM {PriceRecords}
        WHERE record_date = @Date AND is_voided = FALSE;
        """;

    public async Task<int> CountPricesDatedAsync(DateOnly date, CancellationToken cancellationToken = default)
    {
        await using var connection = await connectionFactory.OpenConnectionAsync(cancellationToken);
        return await connection.ExecuteScalarAsync<int>(new CommandDefinition(CountSql, new { Date = date }, cancellationToken: cancellationToken));
    }
}
