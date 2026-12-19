using MolBhav.Domain.Notification;
using MolBhav.Infrastructure.Notifications;
using Xunit;

namespace MolBhav.UnitTests.Notification;

public sealed class FcmPushDataTests
{
    [Fact]
    public void Carries_the_product_and_market_under_the_names_the_app_reads()
    {
        var product = Guid.CreateVersion7();
        var mandi = Guid.CreateVersion7();

        var data = FcmPushData.For(new NotificationTarget(product, mandi))!;

        Assert.Equal(product.ToString(), data["productId"]);
        Assert.Equal(mandi.ToString(), data["mandiId"]);
    }

    [Fact]
    public void Leaves_out_what_is_not_there()
    {
        Assert.Null(FcmPushData.For(null));
        Assert.False(FcmPushData.For(new NotificationTarget(Guid.CreateVersion7(), null))!.ContainsKey("mandiId"));
    }
}
