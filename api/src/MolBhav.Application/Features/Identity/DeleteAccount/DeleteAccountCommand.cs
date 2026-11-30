using FluentValidation;
using MolBhav.Application.Abstractions.Authentication;
using MolBhav.Application.Abstractions.Billing;
using MolBhav.Application.Abstractions.Identity;
using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Domain.Common.Results;
using MolBhav.Domain.Identity;

namespace MolBhav.Application.Features.Identity.DeleteAccount;

/// <summary>
/// More → Delete account. Permanently removes the signed-in user and what belongs to them. A user who has a password
/// must give it, so an unlocked phone is not enough.
/// </summary>
public sealed record DeleteAccountCommand(string? Password) : ICommand;

internal sealed class DeleteAccountCommandValidator : AbstractValidator<DeleteAccountCommand>
{
    public DeleteAccountCommandValidator() => RuleFor(x => x.Password).MaximumLength(PasswordPolicy.MaxLength);
}

internal sealed class DeleteAccountCommandHandler(
    IUserRepository users,
    ICurrentUser currentUser,
    IPasswordHasher passwordHasher,
    ISubscriptionRepository subscriptions,
    IAccountEraser eraser)
    : ICommandHandler<DeleteAccountCommand>
{
    public async Task<Result> Handle(DeleteAccountCommand request, CancellationToken cancellationToken)
    {
        var user = await users.GetByIdAsync(currentUser.GetRequiredUserId(), cancellationToken);
        if (user is null)
        {
            return Result.Failure(Error.NotFound("User.NotFound", "User not found."));
        }

        // The last way into the admin tools is never removed from the app.
        if (user.Role == UserRole.Admin)
        {
            return Result.Failure(Error.Forbidden("Account.AdminCannotBeDeleted", "An admin account cannot be deleted from the app."));
        }

        if (user.HasPassword
            && passwordHasher.Verify(user.PasswordHash, request.Password ?? string.Empty) == PasswordVerificationResult.Failed)
        {
            return Result.Failure(Error.Validation("Password.CurrentIncorrect", "The password is incorrect."));
        }

        if (await subscriptions.GetActiveByUserAsync(user.Id, cancellationToken) is not null)
        {
            return Result.Failure(Error.Conflict(
                "Account.SubscriptionActive", "Cancel your paid plan, or contact support, before deleting the account."));
        }

        await eraser.EraseAsync(user.Id, user.PhoneNumber, cancellationToken);
        return Result.Success();
    }
}