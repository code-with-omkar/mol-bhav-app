using FluentValidation;

namespace MolBhav.Application.Features.Billing.GooglePlay;

internal sealed class VerifyGooglePlayPurchaseCommandValidator : AbstractValidator<VerifyGooglePlayPurchaseCommand>
{
    public VerifyGooglePlayPurchaseCommandValidator()
    {
        RuleFor(x => x.PurchaseToken).NotEmpty().MaximumLength(512);
    }
}
