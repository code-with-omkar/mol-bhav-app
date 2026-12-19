import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/di/injection.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/mb_dimens.dart';
import '../domain/home_banners.dart';
import 'home_banners_cubit.dart';

/// The pictures an admin uploads, at the top of Home: ads and information
/// posts that move on by themselves. Every picture is fitted, never cropped,
/// on plain white inside rounded corners; nothing shows when there are none.
class HomeBannerCarousel extends StatefulWidget {
  const HomeBannerCarousel({super.key});

  @override
  State<HomeBannerCarousel> createState() => _HomeBannerCarouselState();
}

class _HomeBannerCarouselState extends State<HomeBannerCarousel> {
  static const _interval = Duration(seconds: 5);

  final _controller = PageController();
  Timer? _timer;
  int _page = 0;
  int _count = 0;

  @override
  void initState() {
    super.initState();
    getIt<HomeBannersCubit>().load();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  /// One banner stays put; several advance every few seconds.
  void _schedule(int count) {
    if (count == _count && (_timer != null || count < 2)) return;
    _count = count;
    _timer?.cancel();
    _timer = null;
    if (count < 2) return;
    _timer = Timer.periodic(_interval, (_) {
      if (!_controller.hasClients || !mounted) return;
      final next = (_page + 1) % _count;
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.jumpToPage(next);
      } else {
        _controller.animateToPage(
          next,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  Future<void> _open(HomeBanner banner) async {
    final link = banner.linkUrl;
    if (link == null || link.isEmpty) return;
    if (link.startsWith('/')) {
      context.push(link);
    } else {
      final uri = Uri.tryParse(link);
      if (uri != null) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBannersCubit, HomeBanners>(
      bloc: getIt<HomeBannersCubit>(),
      builder: (context, data) {
        final items = data.items;
        _schedule(items.length);
        final c = context.mbColors;
        final l10n = context.l10n;
        // Until an admin uploads pictures, show a sample so Home keeps its shape.
        if (items.isEmpty) {
          return const Padding(
            padding: EdgeInsets.only(bottom: MbSpacing.s3),
            child: AspectRatio(aspectRatio: 3, child: _SampleBanner()),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: MbSpacing.s3),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              AspectRatio(
                aspectRatio: data.ratio,
                child: PageView.builder(
                  controller: _controller,
                  itemCount: items.length,
                  onPageChanged: (i) => setState(() => _page = i),
                  itemBuilder: (context, i) {
                    final banner = items[i];
                    return GestureDetector(
                      onTap: banner.linkUrl == null
                          ? null
                          : () => _open(banner),
                      child: ColoredBox(
                        color: Colors.white,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CachedNetworkImage(
                              imageUrl: banner.imageUrl,
                              fit: BoxFit.contain,
                              errorWidget: (_, _, _) => const SizedBox.shrink(),
                            ),
                            Positioned(
                              top: MbSpacing.s2,
                              left: MbSpacing.s2,
                              child: _Tag(
                                label: banner.kind == HomeBannerKind.ad
                                    ? l10n.bannerSponsored
                                    : l10n.bannerInfo,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (items.length > 1)
                Positioned(
                  bottom: 6,
                  child: Row(
                    children: [
                      for (var i = 0; i < items.length; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: i == _page ? 18 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: i == _page
                                ? c.primary
                                : Colors.white.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Placeholder picture shown while no banner has been uploaded.
class _SampleBanner extends StatelessWidget {
  const _SampleBanner();

  @override
  Widget build(BuildContext context) {
    final c = context.mbColors;
    final t = context.mbText;
    final l10n = context.l10n;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [c.hero, c.primary],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            right: -24,
            bottom: -24,
            child: Opacity(
              opacity: 0.18,
              child: Image.asset(
                'assets/branding/molbhav_mark.png',
                width: 150,
                height: 150,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(MbSpacing.s4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.bannerSampleTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: t.title.copyWith(color: c.inkOnHero),
                ),
                const SizedBox(height: 4),
                FractionallySizedBox(
                  widthFactor: 0.72,
                  child: Text(
                    l10n.bannerSampleBody,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: t.caption.copyWith(
                      color: c.inkOnHero.withValues(alpha: 0.9),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: MbSpacing.s2,
            left: MbSpacing.s2,
            child: _Tag(label: l10n.bannerInfo),
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: Colors.black.withValues(alpha: 0.55),
      borderRadius: BorderRadius.circular(MbRadius.pill),
    ),
    child: Text(
      label,
      style: context.mbText.micro.copyWith(color: Colors.white),
    ),
  );
}
