import 'package:equatable/equatable.dart';

/// Everything the Home dashboard shows, in one response.
class HomeDashboard extends Equatable {
  const HomeDashboard({
    required this.userName,
    required this.businessType,
    required this.districtName,
    required this.stateName,
    required this.hasUnreadAlerts,
    required this.categories,
    required this.topOpportunities,
    required this.watchlist,
  });

  /// Empty until the user enters a name.
  final String userName;
  final String businessType;
  final String districtName;
  final String stateName;
  final bool hasUnreadAlerts;

  /// The user's selected procurement categories.
  final List<HomeCategory> categories;

  /// Best current opportunities for watched products, biggest saving first
  /// (at most five).
  final List<TopOpportunity> topOpportunities;

  /// First few watchlist items.
  final List<WatchlistPreview> watchlist;

  @override
  List<Object?> get props => [
    userName,
    businessType,
    districtName,
    stateName,
    hasUnreadAlerts,
    categories,
    topOpportunities,
    watchlist,
  ];
}

class HomeCategory extends Equatable {
  const HomeCategory({
    required this.code,
    required this.name,
    required this.highlights,
  });

  final String code;
  final String name;
  final List<String> highlights;

  @override
  List<Object?> get props => [code, name, highlights];
}

class TopOpportunity extends Equatable {
  const TopOpportunity({
    required this.commodityId,
    required this.product,
    required this.categoryCode,
    this.productCode = '',
    required this.priceSource,
    required this.updatedAt,
    required this.price,
    required this.unit,
    required this.change,
    required this.percent,
    required this.trend,
    required this.bestMarketName,
    this.opportunityId,
    this.referenceMarketName,
    this.savingsPercent,
  });

  final String commodityId;
  final String product;
  final String categoryCode;
  final String productCode;

  /// Where the headline price comes from, e.g. "Mandi Price (Pune)".
  final String priceSource;
  final DateTime updatedAt;
  final num price;
  final String unit;
  final num? change;
  final double? percent;
  final List<num> trend;
  final String? bestMarketName;

  /// Set for a market opportunity: opens its detail screen.
  final String? opportunityId;

  /// The home-district market the saving is measured against.
  final String? referenceMarketName;

  /// Saving after costs, in percent of the reference price.
  final num? savingsPercent;

  @override
  List<Object?> get props => [
    commodityId,
    product,
    categoryCode,
    productCode,
    priceSource,
    updatedAt,
    price,
    unit,
    change,
    percent,
    trend,
    bestMarketName,
    opportunityId,
    referenceMarketName,
    savingsPercent,
  ];
}

class WatchlistPreview extends Equatable {
  const WatchlistPreview({
    required this.commodityId,
    required this.marketId,
    required this.name,
    required this.categoryCode,
    this.productCode = '',
    required this.price,
    required this.unit,
    required this.percent,
  });

  final String commodityId;
  final String marketId;
  final String name;
  final String categoryCode;
  final String productCode;
  final num price;
  final String unit;
  final double? percent;

  @override
  List<Object?> get props => [
    commodityId,
    marketId,
    name,
    categoryCode,
    productCode,
    price,
    unit,
    percent,
  ];
}
