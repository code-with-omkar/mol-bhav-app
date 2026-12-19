import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../../../core/ads/ad_request_factory.dart';
import '../../../../core/ads/ads_config.dart';
import '../../../../core/ads/mobile_ads_bootstrap.dart';
import '../../../../core/di/injection.dart';
import '../../../app_features/domain/app_features.dart';
import '../../../app_features/presentation/feature_switches_cubit.dart';
import 'ads_visibility.dart';

/// Where a banner sits. Each position has its own admin switch, so an admin
/// can turn one off without touching the others.
enum BannerPosition {
  /// Across the top of a screen's content.
  top(AppFeature.adsBannerTop),

  /// Inside the content, between sections. A fixed 320x100 banner.
  middle(AppFeature.adsBannerMiddle),

  /// Fixed to the bottom edge.
  bottom(AppFeature.adsBannerBottom);

  const BannerPosition(this.feature);

  final AppFeature feature;
}

/// A banner ad. The bottom one is anchored to the screen edge; top and middle
/// sit in the content. Collapses to nothing for Pro users, on web, when an
/// admin has switched this position off, and until (or unless) an ad loads, so
/// the layout never shows an empty grey strip.
class BannerAdSlot extends StatelessWidget {
  const BannerAdSlot({super.key, this.position = BannerPosition.bottom});

  final BannerPosition position;

  @override
  Widget build(BuildContext context) {
    final on = context.showsAds && context.featureOn(position.feature);
    return on ? _Banner(position: position) : const SizedBox.shrink();
  }
}

class _Banner extends StatefulWidget {
  const _Banner({required this.position});

  final BannerPosition position;

  @override
  State<_Banner> createState() => _BannerState();
}

class _BannerState extends State<_Banner> {
  BannerAd? _ad;
  AdSize? _size;
  bool _loaded = false;
  int? _width;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final width = MediaQuery.sizeOf(context).width.truncate();
    // Reload when the width changes (rotation); the size is width-specific.
    if (width != _width) {
      _width = width;
      _load(width);
    }
  }

  Future<void> _load(int width) async {
    await getIt<MobileAdsBootstrap>().ensureInitialized();
    final size = widget.position == BannerPosition.middle
        ? AdSize.largeBanner
        : await AdSize.getLargeAnchoredAdaptiveBannerAdSize(width);
    if (!mounted || size == null || width != _width) return;

    final old = _ad;
    final ad = BannerAd(
      adUnitId: AdsConfig.bannerUnitId,
      request: getIt<AdRequestFactory>().build(),
      size: size,
      listener: BannerAdListener(
        onAdLoaded: (loaded) {
          if (mounted && identical(_ad, loaded)) setState(() => _loaded = true);
        },
        onAdFailedToLoad: (failed, _) {
          failed.dispose();
          // A banner replaced after a rotation must not clear its successor.
          if (mounted && identical(_ad, failed)) {
            setState(() {
              _ad = null;
              _loaded = false;
            });
          }
        },
      ),
    );
    // Swap first, then dispose: the old AdWidget must leave the tree before
    // its ad is released.
    setState(() {
      _ad = ad;
      _size = size;
      _loaded = false;
    });
    await old?.dispose();
    await ad.load();
  }

  @override
  void dispose() {
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _ad;
    final size = _size;
    if (ad == null || size == null || !_loaded) return const SizedBox.shrink();
    final banner = SizedBox(
      width: size.width.toDouble(),
      height: size.height.toDouble(),
      child: AdWidget(ad: ad),
    );
    return switch (widget.position) {
      // Anchored to the edge: keep clear of the gesture bar.
      BannerPosition.bottom => SafeArea(top: false, child: banner),
      // In the content: centred, with a little air above and below.
      BannerPosition.top || BannerPosition.middle => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Center(child: banner),
      ),
    };
  }
}
