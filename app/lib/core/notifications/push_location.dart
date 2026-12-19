import '../router/app_routes.dart';

/// Where tapping a notification leads: the product's prices when the message
/// names a product (`productId`, and `mandiId` for one market), else Alerts.
String pushLocation(Map<String, Object?> data) {
  String? id(String key) {
    final value = data[key];
    return value is String && value.isNotEmpty ? value : null;
  }

  final product = id('productId');
  if (product == null) return AppRoutes.alerts;
  final mandi = id('mandiId');
  return mandi == null
      ? AppRoutes.marketsFor(commodityId: product)
      : AppRoutes.trendsFor(product, mandi);
}
