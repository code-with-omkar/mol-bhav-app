import '../../../core/error/result.dart';

/// A part of the app an admin can switch off for everyone
/// (`GET /app-features`).
enum AppFeature {
  /// Every in-content ad slot (sponsored cards and AdMob native ads).
  ads('Ads'),

  /// The Reports screen and the shortcuts to it.
  reports('Reports'),

  /// The cost estimator and the shortcuts to it.
  costEstimator('CostEstimator'),

  /// Paid plans: the Subscription and Plans screens and checkout.
  subscriptions('Subscriptions', onByDefault: false),

  /// The banner ad at the top of a screen.
  adsBannerTop('AdsBannerTop'),

  /// The banner ad in the middle of a screen's content.
  adsBannerMiddle('AdsBannerMiddle'),

  /// The banner ad fixed to the bottom of a screen.
  adsBannerBottom('AdsBannerBottom');

  const AppFeature(this.wire, {this.onByDefault = true});

  /// The name the API uses.
  final String wire;

  /// What applies until the server says otherwise. Paid plans wait to be
  /// launched; everything else is on.
  final bool onByDefault;

  /// A feature this build does not know (added by a newer API) reads as null
  /// and is ignored.
  static AppFeature? fromWire(String value) {
    for (final f in AppFeature.values) {
      if (f.wire.toLowerCase() == value.toLowerCase()) return f;
    }
    return null;
  }
}

abstract interface class AppFeaturesRepository {
  /// Each known feature and whether it is on. One the server did not list
  /// has its default.
  Future<Result<Map<AppFeature, bool>>> getAll();

  /// Admin: turns a feature on or off for everyone.
  Future<Result<void>> set(AppFeature feature, {required bool enabled});
}
