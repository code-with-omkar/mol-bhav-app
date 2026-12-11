import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

/// How Pro is paid for in the app.
///
/// Play Store rules require digital subscriptions to be sold through Google
/// Play, so that is the default. Razorpay stays in the project for builds that
/// are not distributed through Play: build with
/// `--dart-define=PAYMENT_PROVIDER=razorpay` to use it (also what a
/// development server without a real gateway needs).
abstract final class PaymentConfig {
  static const _provider = String.fromEnvironment(
    'PAYMENT_PROVIDER',
    defaultValue: 'play',
  );

  static bool get usesGooglePlay =>
      _provider == 'play' &&
      !kIsWeb &&
      defaultTargetPlatform == TargetPlatform.android;
}

/// Google Play Billing, through the `in_app_purchase` plugin.
///
/// Not an injectable: the checkout route builds one on demand, so no code
/// generation is needed and nothing touches the store until checkout opens.
class PlayBillingService {
  PlayBillingService([InAppPurchase? store])
    : _store = store ?? InAppPurchase.instance;

  final InAppPurchase _store;

  /// Every purchase update: new, restored, pending, cancelled or failed.
  Stream<List<PurchaseDetails>> get purchaseUpdates => _store.purchaseStream;

  Future<bool> isAvailable() => _store.isAvailable();

  /// The base offer of [basePlanId] (the whole product when `null`), with the
  /// price Google shows, or `null` when Play does not list it.
  Future<ProductDetails?> findProduct(
    String productId,
    String? basePlanId,
  ) async {
    final response = await _store.queryProductDetails({productId});
    for (final details in response.productDetails) {
      if (details is! GooglePlayProductDetails) continue;
      final offers = details.productDetails.subscriptionOfferDetails;
      final index = details.subscriptionIndex;
      if (offers == null || index == null || index >= offers.length) continue;

      final offer = offers[index];
      final isBaseOffer = offer.offerId == null;
      if (isBaseOffer && (basePlanId == null || offer.basePlanId == basePlanId)) {
        return details;
      }
    }
    return null;
  }

  /// Opens Google Play's purchase sheet. [userId] is attached to the purchase
  /// so the API can tell whose it is. Returns false when the sheet could not
  /// be started.
  Future<bool> buy(ProductDetails product, {required String userId}) =>
      _store.buyNonConsumable(
        purchaseParam: GooglePlayPurchaseParam(
          productDetails: product,
          applicationUserName: userId,
        ),
      );

  /// Tells Play the app has dealt with a purchase, so it is not delivered
  /// again.
  Future<void> complete(PurchaseDetails purchase) =>
      _store.completePurchase(purchase);
}
