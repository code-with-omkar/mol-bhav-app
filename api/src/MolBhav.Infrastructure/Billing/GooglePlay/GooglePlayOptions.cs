namespace MolBhav.Infrastructure.Billing.GooglePlay;

/// <summary>
/// Bound from <c>Billing:GooglePlay</c>. Nothing secret here: the service-account key is the same one used for push
/// notifications (<c>Push:Fcm:ServiceAccountJson</c>), which must be invited in Play Console to read purchases.
/// </summary>
public sealed class GooglePlayOptions
{
    public const string Section = "Billing:GooglePlay";

    /// <summary>The app's Android package name, e.g. com.molbhav.mol_bhav.</summary>
    public string PackageName { get; init; } = string.Empty;

    /// <summary>Which plan each Play product (and base plan) is sold as.</summary>
    public IReadOnlyList<GooglePlayProduct> Products { get; init; } = [];
}

public sealed class GooglePlayProduct
{
    public string ProductId { get; init; } = string.Empty;

    /// <summary>Leave empty when the product has a single base plan.</summary>
    public string BasePlanId { get; init; } = string.Empty;

    /// <summary>The <c>Code</c> of a plan in billing.plans.</summary>
    public string PlanCode { get; init; } = string.Empty;
}
