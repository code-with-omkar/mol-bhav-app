import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/timestamps.dart';
import '../../../shared/widgets/mb_icon.dart';
import '../../price_status/presentation/price_data_status_cubit.dart';
import '../domain/home_entities.dart';

import 'package:go_router/go_router.dart';

/// Four numbers a buyer can read at a glance: how the watchlist moved today,
/// the best saving on offer, how much price data arrived today and the
/// cheapest market for the top item. A tile with nothing to say is left out.
class HomeNumbersStrip extends StatelessWidget {
  const HomeNumbersStrip({super.key, required this.data});

  final HomeDashboard data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final status = context.watch<PriceDataStatusCubit>().state.status;

    final tiles = <Widget>[];

    final moving = data.watchlist.where((w) => w.percent != null).toList();
    if (moving.isNotEmpty) {
      final up = moving.where((w) => w.percent! > 0).length;
      final down = moving.where((w) => w.percent! < 0).length;
      tiles.add(
        _Tile(
          icon: down > up ? MbIcons.trendDown : MbIcons.trend,
          tone: down > up ? _Tone.down : _Tone.up,
          label: l10n.homeNumMovers,
          value: l10n.homeNumMoversValue(up, down),
          caption: l10n.homeNumMoversCaption,
          onTap: () => context.go(AppRoutes.watchlist),
        ),
      );
    }

    final saving = _bestSaving(data.topOpportunities);
    if (saving != null) {
      tiles.add(
        _Tile(
          icon: MbIcons.opportunity,
          tone: _Tone.green,
          label: l10n.homeNumSaving,
          value: l10n.homeNumSavingValue(formatPercent(saving.savingsPercent!)),
          caption: saving.bestMarketName == null
              ? saving.product
              : '${saving.product} · ${saving.bestMarketName}',
          onTap: () => context.go(AppRoutes.alerts),
        ),
      );
    }

    if (status != null && status.pricesUpdatedToday > 0) {
      final last = status.lastUpdatedAt;
      tiles.add(
        _Tile(
          icon: MbIcons.freshness,
          tone: _Tone.neutral,
          label: l10n.homeNumUpdated,
          value: formatIndian(status.pricesUpdatedToday),
          caption: last == null
              ? l10n.homeNumUpdatedToday
              : context.updatedAt(last),
        ),
      );
    }

    final top = data.topOpportunities
        .where((o) => o.bestMarketName != null && o.bestMarketName!.isNotEmpty)
        .firstOrNull;
    if (top != null) {
      tiles.add(
        _Tile(
          icon: MbIcons.market,
          tone: _Tone.amber,
          label: l10n.homeNumCheapest,
          value: top.bestMarketName!,
          caption: '${top.product} · ${formatInr(top.price)}/${top.unit}',
          onTap: () => context.go(AppRoutes.alerts),
        ),
      );
    }

    if (tiles.isEmpty) return const SizedBox.shrink();
    // One swipeable row: it takes a single line of height instead of a block,
    // and reads as "today's numbers" apart from the list cards below.
    return SizedBox(
      height: 124,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: tiles.length,
        separatorBuilder: (_, _) => const SizedBox(width: MbSpacing.s3),
        itemBuilder: (_, i) => tiles[i],
      ),
    );
  }

  static TopOpportunity? _bestSaving(List<TopOpportunity> items) {
    TopOpportunity? best;
    for (final o in items) {
      final s = o.savingsPercent;
      if (s == null || s <= 0) continue;
      if (best == null || s > best.savingsPercent!) best = o;
    }
    return best;
  }
}

enum _Tone { up, down, green, amber, neutral }

/// A pill-cornered card: a tinted icon chip, a bold value and a muted caption,
/// with a coloured edge on the left that says what kind of number it is.
class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.tone,
    required this.label,
    required this.value,
    required this.caption,
    this.onTap,
  });

  final MbIcons icon;
  final _Tone tone;
  final String label;
  final String value;
  final String caption;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mbColors;
    final t = context.mbText;
    final (Color accent, Color tint) = switch (tone) {
      _Tone.up => (c.priceUp, c.priceUp.withValues(alpha: 0.12)),
      _Tone.down => (c.priceDown, c.priceDown.withValues(alpha: 0.12)),
      _Tone.green => (c.primary, c.surfaceGreen),
      _Tone.amber => (c.accentText, c.surfaceAmber),
      _Tone.neutral => (c.inkMuted, c.surfaceGreenSoft),
    };
    return SizedBox(
      width: 176,
      child: Material(
        color: c.surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MbRadius.lg),
          side: BorderSide(color: c.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 4, color: accent),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    MbSpacing.s3,
                    MbSpacing.s3,
                    MbSpacing.s3,
                    MbSpacing.s2,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: tint,
                              shape: BoxShape.circle,
                            ),
                            child: MbIcon(icon, size: 14, color: accent),
                          ),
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
                      const SizedBox(height: 6),
                      // Long values (a market name, "79.0% cheaper") use the
                      // smaller style and may wrap to a second line.
                      Text(
                        value,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: (value.length > 9 ? t.title : t.valueMd)
                            .copyWith(color: c.ink),
                      ),
                      const Spacer(),
                      Text(
                        caption,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: t.micro.copyWith(color: c.inkMuted),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
