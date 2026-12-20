import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/di/injection.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/share/deep_link_config.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/statuses.dart';
import '../../../shared/widgets/mb_app_bar.dart';
import '../../../shared/widgets/mb_icons.dart';
import '../../../shared/widgets/mb_layout.dart';
import '../../../shared/widgets/mb_panels.dart';
import '../../../shared/widgets/mb_price.dart';
import '../../../shared/widgets/mb_search_select_field.dart';
import '../../../shared/widgets/mb_select_field.dart';
import '../../../shared/widgets/mb_state_views.dart';
import '../../../shared/widgets/mb_trend_chart.dart';
import '../../account/presentation/profile_cubit.dart';
import '../../app_features/domain/app_features.dart';
import '../../app_features/presentation/feature_switches_cubit.dart';
import '../../catalog/domain/catalog.dart';
import '../../monetization/presentation/ads/ads_visibility.dart';
import '../../monetization/presentation/ads/banner_ad_slot.dart';
import '../domain/markets_entities.dart';
import '../../watchlist/presentation/watch_star.dart';
import '../../watchlist/presentation/watchlist_cubit.dart';
import 'markets_cubits.dart';
import 'share/price_share.dart';
import 'share/price_share_data.dart';
import 'trend_insights_section.dart';
import 'trend_range_gate.dart';

/// Historical prices for one commodity in one market. The product and the
/// market can be switched in place; 90D and 1Y open with an ad.
class PriceTrendsPage extends StatefulWidget {
  const PriceTrendsPage({
    super.key,
    required this.commodityId,
    required this.marketId,
  });

  final String commodityId;
  final String marketId;

  @override
  State<PriceTrendsPage> createState() => _PriceTrendsPageState();
}

class _PriceTrendsPageState extends State<PriceTrendsPage> {
  List<CatalogProduct> _products = const [];
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// A new product replaces the chart at the top, so bring the user back to it.
  void _scrollToTop() {
    if (!_scroll.hasClients) return;
    _scroll.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  /// Products of the categories the user registered for: what they can
  /// compare against without leaving the screen.
  Future<void> _loadProducts() async {
    final catalog = getIt<CatalogRepository>();
    final profile = context.read<ProfileCubit>();
    await profile.ensureLoaded();
    final categories = (await catalog.getCategories()).fold(
      (_) => const <CatalogCategory>[],
      (list) => list,
    );
    final mine = userCategories(
      categories,
      profile.state.data?.categoryCodes ?? const <String>[],
    );
    final found = <CatalogProduct>[];
    for (final c in mine) {
      found.addAll(
        (await catalog.getProducts(c.code))
            .fold((_) => const <CatalogProduct>[], (list) => list),
      );
    }
    if (!mounted) return;
    setState(() => _products = found);
  }

  /// A free user opens 90D / 1Y by watching an ad (once a day).
  bool _gated(BuildContext context, TrendRange range) =>
      TrendRangeGate.needsUnlock(range) &&
      context.showsAds &&
      context.featureOn(AppFeature.ads) &&
      !TrendRangeGate.isUnlocked(getIt<SharedPreferences>());

  Future<void> _selectRange(BuildContext context, TrendRange range) async {
    final cubit = context.read<PriceTrendsCubit>();
    if (_gated(context, range)) {
      final unlocked = await TrendRangeGate.unlock(context);
      if (!unlocked || cubit.isClosed) return;
    }
    await cubit.selectRange(range);
  }

  /// The newest point in the loaded range — a trend has no single price, so
  /// the shared card is about the latest day it covers.
  PriceShareData? _shareData(BuildContext context) {
    final cubit = context.read<PriceTrendsCubit>();
    final trend = cubit.state.data.data;
    final latest = trend?.latest;
    if (trend == null || latest == null) return null;
    return PriceShareData(
      productName: trend.commodityName,
      mandiName: trend.marketName,
      minPrice: latest.min,
      maxPrice: latest.max,
      modalPrice: latest.value,
      unitSymbol: trend.unit,
      recordDate: latest.date,
      source: trend.source,
      link: DeepLinkConfig.productLink(
        cubit.commodityId ?? widget.commodityId,
        mandiId: cubit.marketId ?? widget.marketId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Rebuilds on every change, so the ids below follow the selection.
    final cubit = context.watch<PriceTrendsCubit>();
    final commodityId = cubit.commodityId ?? widget.commodityId;
    final marketId = cubit.marketId ?? widget.marketId;
    final watched = context.select<WatchlistCubit, bool>(
      (c) => c.state.isWatched(commodityId),
    );
    // Nothing to share until the range has loaded at least one price.
    final canShare = cubit.state.data.data?.latest != null;
    return Scaffold(
      bottomNavigationBar: const BannerAdSlot(),
      appBar: MbAppBar(
        title: l10n.priceTrendsTitle,
        actions: [
          MbAppBarAction(
            icon: MbIcons.share,
            label: l10n.sharePrice,
            onPressed: !canShare
                ? null
                : () {
                    final data = _shareData(context);
                    if (data != null) sharePriceCard(context, data);
                  },
          ),
          MbAppBarAction(
            icon: MbIcons.watchlist,
            label: watched ? l10n.removeFromWatchlist : l10n.addToWatchlist,
            selected: watched,
            onPressed: () => toggleWatch(context, commodityId),
          ),
          MbAppBarAction(
            icon: MbIcons.alert,
            label: l10n.createAlertAction,
            onPressed: () => context.push(
              AppRoutes.createAlertFor(
                commodityId: commodityId,
                marketId: marketId,
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<PriceTrendsCubit, PriceTrendsState>(
        builder: (context, state) {
          final trend = state.data.data;
          const gap = SizedBox(height: 14);
          return ListView(
            controller: _scroll,
            padding: MbSpacing.screenPadding,
            children: [
              const BannerAdSlot(position: BannerPosition.top),
              _selectors(context, cubit, trend, commodityId, marketId),
              gap,
              MbSegmentedTabs<TrendRange>(
                stretch: true,
                value: state.range,
                onChanged: (range) => _selectRange(context, range),
                options: [
                  for (final range in TrendRange.values)
                    MbTabOption(
                      value: range,
                      // A lock marks the ranges an ad still has to open.
                      label: _gated(context, range)
                          ? '${range.code} \u{1F512}'
                          : range.code,
                    ),
                ],
              ),
              gap,
              if (state.data.status == LoadStatus.failure)
                MbErrorView(failure: state.data.failure!, onRetry: cubit.retry)
              else if (trend == null)
                const MbSectionLoader()
              else
                ..._content(context, cubit, trend, state.data.isLoading),
            ],
          );
        },
      ),
    );
  }

  /// Product and market pickers: change either or both, the chart follows.
  Widget _selectors(
    BuildContext context,
    PriceTrendsCubit cubit,
    PriceTrend? trend,
    String commodityId,
    String marketId,
  ) {
    final l10n = context.l10n;
    // The current market first, then the markets that price the same product.
    final markets = <String, String>{
      marketId: trend?.marketName ?? '',
      for (final m in trend?.related ?? const <RelatedMarketPrice>[])
        m.marketId: m.marketName,
    }..removeWhere((id, name) => name.isEmpty);
    final products = [
      for (final p in _products) MbSelectItem(value: p.id, label: p.name),
      // Always offer the one on screen, even before the catalogue arrives.
      if (trend != null && !_products.any((p) => p.id == commodityId))
        MbSelectItem(value: commodityId, label: trend.commodityName),
    ];
    return Column(
      children: [
        MbSearchSelectField<String>(
          label: l10n.trendProductLabel,
          searchHint: l10n.searchProductsHint,
          value: products.any((i) => i.value == commodityId)
              ? commodityId
              : null,
          onChanged: (id) => cubit.select(commodityId: id),
          items: products,
        ),
        const SizedBox(height: MbSpacing.s3),
        MbSelectField<String>(
          label: l10n.trendMarketLabel,
          icon: MbIcons.market,
          value: markets.containsKey(marketId) ? marketId : null,
          onChanged: markets.length < 2
              ? null
              : (id) => cubit.select(marketId: id),
          items: [
            for (final e in markets.entries)
              MbSelectItem(value: e.key, label: e.value),
          ],
        ),
      ],
    );
  }

  /// Products of the same group as the one on screen.
  List<CatalogProduct> _relatedProducts(String commodityId) {
    final current = _products.where((p) => p.id == commodityId);
    if (current.isEmpty) return const [];
    final group = current.first.subCategoryName;
    return [
      for (final p in _products)
        if (p.subCategoryName == group) p,
    ];
  }

  List<Widget> _content(
    BuildContext context,
    PriceTrendsCubit cubit,
    PriceTrend trend,
    bool busy,
  ) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final dateFormat = DateFormat('MMM d', locale);
    const gap = SizedBox(height: 14);
    return [
      MbRevalidatingBar(active: busy),
      if (trend.points.isEmpty)
        MbEmptyView(message: l10n.trendsEmpty)
      else
        MbTrendChart(
          title: l10n.trendTitle(
            trend.commodityName,
            trend.marketName,
            trend.unit,
          ),
          data: [
            for (final p in trend.points)
              MbTrendPoint(label: dateFormat.format(p.date), value: p.value),
          ],
        ),
      gap,
      MbCard(
        padding: const EdgeInsets.symmetric(
          vertical: MbSpacing.s3,
          horizontal: MbSpacing.s4,
        ),
        child: Row(
          children: [
            Expanded(
              child: MbStat(label: l10n.statMin, value: formatInr(trend.min)),
            ),
            Expanded(
              child: MbStat(
                label: l10n.statModal,
                value: formatInr(trend.modal),
              ),
            ),
            Expanded(
              child: MbStat(label: l10n.statMax, value: formatInr(trend.max)),
            ),
          ],
        ),
      ),
      gap,
      if (trend.points.isNotEmpty)
        TrendInsightsSection(
          trend: trend,
          commodityId: cubit.commodityId ?? '',
          marketId: cubit.marketId ?? '',
          related: _relatedProducts(cubit.commodityId ?? ''),
          onSelectProduct: (id) {
            _scrollToTop();
            cubit.select(commodityId: id);
          },
        ),
      gap,
      const BannerAdSlot(position: BannerPosition.middle),
      if (trend.related.isNotEmpty) ...[
        gap,
        MbSectionHeader(title: l10n.trendCompareToday),
        gap,
        MbGroup(
          children: [
            for (final m in trend.related)
              MbPriceRow(
                name: m.marketName,
                price: formatInr(m.price),
                unit: m.unit,
                percent: m.percent,
                // Same screen, other market: no new page to back out of.
                onTap: () => cubit.select(marketId: m.marketId),
              ),
          ],
        ),
      ],
    ];
  }
}
