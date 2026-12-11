using MolBhav.Application.Abstractions.Billing;
using MolBhav.Application.Abstractions.Messaging;
using MolBhav.Application.Features.Billing.Models;
using MolBhav.Domain.Common.Results;

namespace MolBhav.Application.Features.Billing.GetPlans;

internal sealed class GetPlansQueryHandler(IBillingReadService readService, IGooglePlayBilling googlePlay)
    : IQueryHandler<GetPlansQuery, IReadOnlyList<PlanResponse>>
{
    public async Task<Result<IReadOnlyList<PlanResponse>>> Handle(GetPlansQuery request, CancellationToken cancellationToken)
    {
        var plans = await readService.GetActivePlansAsync(cancellationToken);

        // Tell the app which Google Play product each plan is sold as, so a new plan needs no app update.
        IReadOnlyList<PlanResponse> withPlayIds = [.. plans.Select(plan =>
        {
            var product = googlePlay.ProductForPlan(plan.Code);
            return product is null ? plan : plan with { GooglePlayProductId = product.Value.ProductId, GooglePlayBasePlanId = product.Value.BasePlanId };
        })];

        return Result.Success(withPlayIds);
    }
}
