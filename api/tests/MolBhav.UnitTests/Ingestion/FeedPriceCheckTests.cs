using MolBhav.Application.Abstractions.Ingestion;
using MolBhav.Application.Features.Ingestion.Common;
using MolBhav.Domain.Pricing;

namespace MolBhav.UnitTests.Ingestion;

public sealed class FeedPriceCheckTests
{
    private static IngestedPriceRecord Row(decimal modal, string product = "onion") =>
        new(product, null, LocationKind.Mandi, "apmc-pune", null, null, modal, null, new DateOnly(2026, 11, 28), "quintal");

    [Fact]
    public void The_middle_price_ignores_the_mistakes_around_it()
    {
        var middles = FeedPriceCheck.MiddlePrices([Row(0.01m), Row(1000m), Row(1100m), Row(1200m), Row(90000m)]);

        Assert.Equal(1100m, middles[("onion", "quintal")]);
    }

    [Fact]
    public void A_product_with_few_rows_is_not_judged() =>
        Assert.Empty(FeedPriceCheck.MiddlePrices([Row(0.01m), Row(1000m)]));

    [Theory]
    [InlineData(110, true)]
    [InlineData(11000, true)]
    [InlineData(1100, true)]
    [InlineData(109, false)]
    [InlineData(0.01, false)]
    [InlineData(11001, false)]
    public void Prices_within_ten_times_are_accepted(double price, bool expected) =>
        Assert.Equal(expected, FeedPriceCheck.IsPlausible((decimal)price, 1100m));
}
