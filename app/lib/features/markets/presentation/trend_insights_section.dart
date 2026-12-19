import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/timestamps.dart';
import '../../../shared/widgets/mb_button.dart';
import '../../../shared/widgets/mb_icons.dart';
import '../../../shared/widgets/mb_layout.dart';
import '../../../shared/widgets/mb_panels.dart';
import '../../../shared/widgets/mb_text_field.dart';
import '../../catalog/domain/catalog.dart';
import '../domain/markets_entities.dart';
import '../domain/trend_insights.dart';

/// Everything under the chart that helps a buyer decide: how the price moved,
/// whether today is a good day to buy, the daily prices, related products, a
/// price alert and a quick cost estimate.
class TrendInsightsSection extends StatefulWidget {
  const TrendInsightsSection({
    super.key,
    required this.trend,
    required this.commodityId,
    required this.marketId,
    required this.related,
    required this.onSelectProduct,
  });

  final PriceTrend trend;
  final String commodityId;
  final String marketId;

  /// Products of the same group as the one on screen.
  final List<CatalogProduct> related;
  final ValueChanged<String> onSelectProduct;

  @override
  State<TrendInsightsSection> createState() => _TrendInsightsSectionState();
}

class _TrendInsightsSectionState extends State<TrendInsightsSection> {
  num _quantity = 0;

  @override
  Widget build(BuildContext context) {
    final insights = TrendInsights.of(widget.trend);
    if (insights == null) return const SizedBox.shrink();
    const gap = SizedBox(height: 14);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Summary(trend: widget.trend, insights: insights),
        gap,
        _BuyTiming(insights: insights),
        gap,
        _DailyTable(trend: widget.trend),
        if (widget.related.isNotEmpty) ...[
          gap,
          _RelatedProducts(
            products: widget.related,
            currentId: widget.commodityId,
            onSelect: widget.onSelectProduct,
          ),
        ],
        gap,
        _AlertCard(
          trend: widget.trend,
          commodityId: widget.commodityId,
          marketId: widget.marketId,
        ),
        gap,
        _EstimateCard(
          trend: widget.trend,
          insights: insights,
          quantity: _quantity,
          onQuantity: (q) => setState(() => _quantity = q),
        ),
        gap,
        _DataNote(trend: widget.trend, insights: insights),
      ],
    );
  }
}

/// A signed percent with an arrow, coloured for rise or fall.
String _signed(double value) =>
    '${value >= 0 ? '+' : '−'}${formatPercent(value.abs())}%';

class _Summary extends StatelessWidget {
  const _Summary({required this.trend, required this.insights});

  final PriceTrend trend;
  final TrendInsights insights;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final t = context.mbText;
    final unit = trend.unit;

    Widget change(String label, double? value) => value == null
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.only(top: MbSpacing.s2),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: t.body.copyWith(color: c.inkMuted),
                  ),
                ),
                Text(
                  _signed(value),
                  style: t.title.copyWith(
                    color: value > 0
                        ? c.priceUp
                        : value < 0
                        ? c.priceDown
                        : c.ink,
                  ),
                ),
              ],
            ),
          );

    return MbCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.trendSummaryTitle,
            style: t.caption.copyWith(color: c.inkMuted),
          ),
          const SizedBox(height: MbSpacing.s1),
          Text(
            '${formatInr(insights.latest.value)}/$unit',
            style: t.title.copyWith(color: c.ink, fontSize: 24),
          ),
          change(l10n.trendVsYesterday, insights.vsYesterday),
          change(l10n.trendVsWeek, insights.vsWeek),
          change(l10n.trendVsMonth, insights.vsMonth),
          const Divider(height: MbSpacing.s5),
          Row(
            children: [
              Expanded(
                child: MbStat(
                  label: l10n.trendLowest,
                  value: formatInr(insights.lowest.value),
                ),
              ),
              Expanded(
                child: MbStat(
                  label: l10n.trendAverage,
                  value: formatInr(insights.average),
                ),
              ),
              Expanded(
                child: MbStat(
                  label: l10n.trendHighest,
                  value: formatInr(insights.highest.value),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BuyTiming extends StatelessWidget {
  const _BuyTiming({required this.insights});

  final TrendInsights insights;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final t = context.mbText;
    final locale = Localizations.localeOf(context).languageCode;
    final vs = insights.vsAverage?.abs() ?? 0;
    final text = switch (insights.timing) {
      BuyTiming.low => l10n.trendBuyLow(formatPercent(vs)),
      BuyTiming.high => l10n.trendBuyHigh(formatPercent(vs)),
      BuyTiming.fair => l10n.trendBuyFair,
      BuyTiming.unknown => l10n.trendBuyUnknown,
    };
    final weekday = insights.cheapestWeekday;
    // Any Monday works to name the weekday in the user's language.
    final dayName = weekday == null
        ? null
        : DateFormat.EEEE(locale).format(DateTime(2024, 1, weekday));
    return MbCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.trendBuyTitle,
            style: t.caption.copyWith(color: c.inkMuted),
          ),
          const SizedBox(height: MbSpacing.s1),
          Text(text, style: t.title.copyWith(color: c.ink)),
          if (dayName != null) ...[
            const SizedBox(height: MbSpacing.s2),
            Text(
              l10n.trendBuyWeekday(dayName),
              style: t.body.copyWith(color: c.inkMuted),
            ),
          ],
        ],
      ),
    );
  }
}

/// The last two weeks as exact numbers, newest first.
class _DailyTable extends StatelessWidget {
  const _DailyTable({required this.trend});

  final PriceTrend trend;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final t = context.mbText;
    final locale = Localizations.localeOf(context).languageCode;
    final rows = ([...trend.points]..sort((a, b) => b.date.compareTo(a.date)))
        .take(14)
        .toList();
    final head = t.caption.copyWith(color: c.inkMuted);
    Widget cell(String text, {TextStyle? style, TextAlign? align}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(text, style: style ?? t.body, textAlign: align),
    );
    return MbCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.trendTableTitle, style: head),
          const SizedBox(height: MbSpacing.s2),
          Table(
            columnWidths: const {0: FlexColumnWidth(1.3)},
            children: [
              TableRow(
                children: [
                  cell(l10n.columnDate, style: head),
                  cell(l10n.statMin, style: head, align: TextAlign.end),
                  cell(l10n.statModal, style: head, align: TextAlign.end),
                  cell(l10n.statMax, style: head, align: TextAlign.end),
                ],
              ),
              for (final p in rows)
                TableRow(
                  children: [
                    cell(formatDayMonth(p.date, locale)),
                    cell(
                      p.min == null ? '—' : formatInr(p.min!),
                      align: TextAlign.end,
                    ),
                    cell(
                      formatInr(p.value),
                      style: t.title.copyWith(color: c.ink),
                      align: TextAlign.end,
                    ),
                    cell(
                      p.max == null ? '—' : formatInr(p.max!),
                      align: TextAlign.end,
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RelatedProducts extends StatelessWidget {
  const _RelatedProducts({
    required this.products,
    required this.currentId,
    required this.onSelect,
  });

  final List<CatalogProduct> products;
  final String currentId;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final others = [
      for (final p in products)
        if (p.id != currentId) p,
    ].take(12).toList();
    if (others.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MbSectionHeader(title: l10n.trendRelatedProducts),
        const SizedBox(height: MbSpacing.s3),
        Wrap(
          spacing: MbSpacing.s2,
          runSpacing: MbSpacing.s2,
          children: [
            for (final p in others)
              ActionChip(label: Text(p.name), onPressed: () => onSelect(p.id)),
          ],
        ),
      ],
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({
    required this.trend,
    required this.commodityId,
    required this.marketId,
  });

  final PriceTrend trend;
  final String commodityId;
  final String marketId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final t = context.mbText;
    return MbCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.trendAlertTitle, style: t.title.copyWith(color: c.ink)),
          const SizedBox(height: MbSpacing.s1),
          Text(
            l10n.trendAlertBody(trend.commodityName, trend.marketName),
            style: t.body.copyWith(color: c.inkMuted),
          ),
          const SizedBox(height: MbSpacing.s3),
          MbButton(
            label: l10n.createAlertAction,
            icon: MbIcons.alert,
            onPressed: () => context.push(
              AppRoutes.createAlertFor(
                commodityId: commodityId,
                marketId: marketId,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EstimateCard extends StatelessWidget {
  const _EstimateCard({
    required this.trend,
    required this.insights,
    required this.quantity,
    required this.onQuantity,
  });

  final PriceTrend trend;
  final TrendInsights insights;
  final num quantity;
  final ValueChanged<num> onQuantity;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final t = context.mbText;
    final price = insights.latest.value;
    return MbCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.trendEstimateTitle, style: t.title.copyWith(color: c.ink)),
          const SizedBox(height: MbSpacing.s3),
          MbTextField(
            label: '${l10n.quantityLabel} (${trend.unit})',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
            onChanged: (text) => onQuantity(num.tryParse(text) ?? 0),
          ),
          if (quantity > 0) ...[
            const SizedBox(height: MbSpacing.s3),
            Text(
              l10n.trendEstimateResult(
                formatInr(quantity * price),
                '${formatInr(price)}/${trend.unit}',
              ),
              style: t.title.copyWith(color: c.primaryText),
            ),
          ],
          const SizedBox(height: MbSpacing.s2),
          MbTextLink(
            label: l10n.trendEstimateOpen,
            onPressed: () => context.push(AppRoutes.costEstimator),
          ),
        ],
      ),
    );
  }
}

/// Source and freshness; says so plainly when the market has not reported
/// lately, with the last price it did report.
class _DataNote extends StatelessWidget {
  const _DataNote({required this.trend, required this.insights});

  final PriceTrend trend;
  final TrendInsights insights;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final t = context.mbText;
    final locale = Localizations.localeOf(context).languageCode;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final last = insights.latest.date;
    final stale = DateTime(
      last.year,
      last.month,
      last.day,
    ).isBefore(today.subtract(const Duration(days: 1)));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (stale) ...[
          Text(
            l10n.trendStaleNote(
              formatDayMonth(last, locale),
              '${formatInr(insights.latest.value)}/${trend.unit}',
            ),
            style: t.body.copyWith(color: c.inkMuted),
          ),
          const SizedBox(height: MbSpacing.s2),
        ],
        MbSourceNote(
          source: trend.source,
          updated: context.updatedAt(insights.latest.date),
        ),
      ],
    );
  }
}
