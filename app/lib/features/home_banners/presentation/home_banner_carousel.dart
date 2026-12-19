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
/// posts. Each shape gets its own row; the pictures in a row move on by
/// themselves. Every picture is fitted, never cropped, on plain white inside
/// rounded corners; nothing shows when there are none.
class HomeBannerCarousel extends StatefulWidget {
  const HomeBannerCarousel({super.key});

  @override
  State<HomeBannerCarousel> createState() => _HomeBannerCarouselState();
}

class _HomeBannerCarouselState extends State<HomeBannerCarousel> {
  @override
  void initState() {
    super.initState();
    getIt<HomeBannersCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBannersCubit, HomeBanners>(
      bloc: getIt<HomeBannersCubit>(),
      builder: (context, data) {
        final rows = data.rows;
        if (rows.isEmpty) return const SizedBox.shrink();
        return Column(
          children: [
            for (final row in rows)
              _BannerRow(key: ValueKey(row.aspectRatio), row: row),
          ],
        );
      },
    );
  }
}

/// The banners of one shape: one picture, or several that advance every few
/// seconds.
class _BannerRow extends StatefulWidget {
  const _BannerRow({super.key, required this.row});

  final HomeBannerRow row;

  @override
  State<_BannerRow> createState() => _BannerRowState();
}

class _BannerRowState extends State<_BannerRow> {
  static const _interval = Duration(seconds: 5);

  final _controller = PageController();
  Timer? _timer;
  int _page = 0;

  List<HomeBanner> get _items => widget.row.items;

  @override
  void initState() {
    super.initState();
    _schedule();
  }

  @override
  void didUpdateWidget(_BannerRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.row.items.length != _items.length) {
      if (_page >= _items.length) _page = 0;
      _schedule();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _schedule() {
    _timer?.cancel();
    _timer = null;
    if (_items.length < 2) return;
    _timer = Timer.periodic(_interval, (_) {
      if (!_controller.hasClients || !mounted) return;
      final next = (_page + 1) % _items.length;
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
    final items = _items;
    final c = context.mbColors;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(bottom: MbSpacing.s3),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          AspectRatio(
            aspectRatio: widget.row.ratio,
            child: PageView.builder(
              controller: _controller,
              itemCount: items.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (context, i) {
                final banner = items[i];
                return GestureDetector(
                  onTap: banner.linkUrl == null ? null : () => _open(banner),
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
