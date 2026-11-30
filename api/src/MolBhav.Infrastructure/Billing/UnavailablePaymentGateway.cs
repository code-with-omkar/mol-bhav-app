using MolBhav.Application.Abstractions.Billing;

namespace MolBhav.Infrastructure.Billing;

/// <summary>Used outside Development while no payment keys are configured: no order is created and nothing verifies.</summary>
internal sealed class UnavailablePaymentGateway : IPaymentGateway
{
    public string PublicKeyId => string.Empty;

    public bool IsStub => false;

    public Task<CreateOrderResult> CreateOrderAsync(CreateOrderRequest request, CancellationToken ct = default)
    {
        ArgumentNullException.ThrowIfNull(request);
        return Task.FromResult(CreateOrderResult.Failed(request, "Payments are not configured."));
    }

    public bool VerifyCheckoutSignature(string orderId, string paymentId, string signature) => false;

    public bool VerifyWebhookSignature(string rawBody, string signatureHeader) => false;
}