using MolBhav.Domain.SharedKernel;

namespace MolBhav.Application.Abstractions.Identity;

/// <summary>Permanently removes an account and the data that belongs to it, inside the caller's transaction.</summary>
public interface IAccountEraser
{
    Task EraseAsync(Guid userId, PhoneNumber phoneNumber, CancellationToken cancellationToken = default);
}