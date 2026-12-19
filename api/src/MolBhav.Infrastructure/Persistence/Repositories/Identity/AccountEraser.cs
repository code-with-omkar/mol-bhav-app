using Microsoft.EntityFrameworkCore;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Domain.SharedKernel;

namespace MolBhav.Infrastructure.Persistence.Repositories.Identity;

/// <summary>
/// A real delete, not the soft delete the rest of the app uses. Removing the user row cascades to everything that
/// references it (watchlist, alerts, devices, sessions, reports, subscriptions and so on). The statements before it
/// cover what does not cascade: support messages the user wrote, and rows keyed without a foreign key. A new table
/// that holds a user's data must either cascade from <c>identity.users</c> or be added here.
/// </summary>
internal sealed class AccountEraser(MolBhavDbContext dbContext) : IAccountEraser
{
    public async Task EraseAsync(Guid userId, PhoneNumber phoneNumber, CancellationToken cancellationToken = default)
    {
        ArgumentNullException.ThrowIfNull(phoneNumber);
        var database = dbContext.Database;
        var phone = phoneNumber.Value;

        await database.ExecuteSqlAsync($"DELETE FROM support.support_ticket_messages WHERE author_user_id = {userId}", cancellationToken);
        await database.ExecuteSqlAsync($"DELETE FROM support.support_tickets WHERE user_id = {userId}", cancellationToken);
        await database.ExecuteSqlAsync($"DELETE FROM promotions.campaign_user_daily_counts WHERE user_id = {userId}", cancellationToken);
        await database.ExecuteSqlAsync($"DELETE FROM identity.otp_challenges WHERE phone_number = {phone}", cancellationToken);
        await database.ExecuteSqlAsync($"DELETE FROM identity.users WHERE id = {userId}", cancellationToken);
    }
}