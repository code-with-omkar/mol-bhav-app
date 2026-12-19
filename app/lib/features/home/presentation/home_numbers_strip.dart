import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/timestamps.dart';
import '../../../shared/widgets/mb_icon.dart';
import '../../price_status/presentation/price_data_status_cubit.dart';
import '../domain/home_entities.dart';

/// One full-width summary bar under the banner: how the watchlist moved today
/// and how much price data arrived today. It always shows; a number with
/// nothing behind it reads 0.
class HomeNumbersStrip extends StatelessWidget {
  const HomeNumbersStrip({super.key, required this.data});

  final HomeDashboard data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final status = context.watch<PriceDataStatusCubit>().state.status;

    final moving = data.watchlist.where((w) => w.percent != null);
    final up = moving.where((w) => w.percent! > 0).length;
    final down = moving.where((w) => w.percent! < 0).length;

    final updated = status?.pricesUpdatedToday ?? 0;
    final last = status?.lastUpdatedAt;

    return Material(
      color: c.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MbRadius.lg),
        side: BorderSide(color: c.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _Segment(
                icon: down > up ? MbIcons.trendDown : MbIcons.trend,
                accent: down > up ? c.priceDown : c.priceUp,
                label: l10n.homeNumMovers,
                value: l10n.homeNumMoversValue(up, down),
                caption: l10n.homeNumMoversCaption,
                onTap: () => context.go(AppRoutes.watchlist),
              ),
            ),
            VerticalDivider(width: 1, thickness: 1, color: c.border),
            Expanded(
              child: _Segment(
                icon: MbIcons.freshness,
                accent: c.inkMuted,
                label: l10n.homeNumUpdated,
                value: formatIndian(updated),
                caption: updated == 0
                    ? ''
                    : last == null
                    ? l10n.homeNumUpdatedToday
                    : context.updatedAt(last),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A label with a small icon, a bold value and a muted caption.
class _Segment extends StatelessWidget {
  const _Segment({
    required this.icon,
    required this.accent,
    required this.label,
    required this.value,
    required this.caption,
    this.onTap,
  });

  final MbIcons icon;
  final Color accent;
  final String label;
  final String value;
  final String caption;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mbColors;
    final t = context.mbText;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: MbSpacing.s3,
          vertical: MbSpacing.s3,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                MbIcon(icon, size: 16, color: accent),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: t.micro.copyWith(color: c.inkMuted),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: t.valueMd.copyWith(color: c.ink),
            ),
            if (caption.isNotEmpty)
              Text(
                caption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t.micro.copyWith(color: c.inkMuted),
              ),
          ],
        ),
      ),
    );
  }
}
