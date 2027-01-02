import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/mb_search_select_field.dart';
import '../../../shared/widgets/mb_filterable_list.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/share/deep_link_config.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/statuses.dart';
import '../../../core/utils/timestamps.dart';
import '../../../shared/widgets/category_visuals.dart';
import '../../../shared/widgets/mb_appear.dart';
import '../../../shared/widgets/mb_app_bar.dart';
import '../../../shared/widgets/mb_chip_group.dart';
import '../../../shared/widgets/mb_icons.dart';
import '../../../shared/widgets/mb_layout.dart';
import '../../../shared/widgets/mb_panels.dart';
import '../../../shared/widgets/mb_price.dart';
import '../../../shared/widgets/mb_select_field.dart';
import '../../../shared/widgets/mb_state_views.dart';
import '../domain/markets_entities.dart';
import '../../promotions/domain/promotions.dart';
import '../../promotions/presentation/ad_slot.dart';
import '../../watchlist/presentation/watch_star.dart';
import '../../watchlist/presentation/watchlist_cubit.dart';
import 'market_picker.dart';
import 'markets_cubits.dart';
import 'share/price_share.dart';
import 'share/price_share_data.dart';

/// Mandi / supplier comparison matrix with the best market called out.
class MarketComparisonPage extends StatelessWidget {
  const MarketComparisonPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final commodityId = context.select<MarketComparisonCubit, String?>(
      (c) => c.state.commodityId,
    );
    final watched = context.select<WatchlistCubit, bool>(
      (c) => commodityId != null && c.state.isWatched(commodityId),
    );
    return Scaffold(
      appBar: MbAppBar(
        title: l10n.marketComparisonTitle,
        actions: [
          MbAppBarAction(
            icon: MbIcons.market,
            label: l10n.browseByMandi,
            onPressed: () => context.push(AppRoutes.mandiPrices),
          ),
          MbAppBarAction(
            icon: MbIcons.watchlist,
            label: watched ? l10n.removeFromWatchlist : l10n.addToWatchlist,
            selected: watched,
            onPressed: commodityId == null
                ? null
                : () => toggleWatch(context, commodityId),
          ),
        ],
      ),
      body: BlocBuilder<MarketComparisonCubit, MarketComparisonState>(
        builder: (context, state) {
          final cubit = context.read<MarketComparisonCubit>();
          final comparison = state.comparison;
          return switch (state.status) {
            LoadStatus.failure => MbErrorView(
              failure: state.failure!,
              onRetry: cubit.load,
            ),
            LoadStatus.ready when comparison == null => MbEmptyView(
              message: l10n.comparisonEmpty,
              onRetry: cubit.load,
            ),
            LoadStatus.ready => _Content(state: state, comparison: comparison!),
            _ => const MbLoadingView(),
          };
        },
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.state, required this.comparison});

  final MarketComparisonState state;
  final MarketComparison comparison;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<MarketComparisonCubit>();
    final watchedIds = context.select<WatchlistCubit, Set<String>>(
      (w) => {for (final i in w.state.items) i.commodityId},
    );
    // Watched products first, each group in its usual order.
    final products = [
      ...state.visibleCommodities.where((c) => watchedIds.contains(c.id)),
      ...state.visibleCommodities.where((c) => !watchedIds.contains(c.id)),
    ];
    final district = state.district;
    final rows = district.isEmpty
        ? comparison.rows
        : [
            for (final r in comparison.rows)
              if (r.districtName == district) r,
          ];
    final best = comparison.rowFor(comparison.bestMarketId);
    final home = comparison.rowFor(comparison.homeMarketId);
    final saving = best != null && home != null && best != home
        ? home.price - best.price
        : null;
    const gap = SizedBox(height: 14);

    return Stack(
      children: [
        ListView(
          padding: MbSpacing.screenPadding,
          children: [
            // One category is no choice to make, so the chips only appear when
            // there are two or more.
            if (state.categories.length > 1) ...[
              MbChipGroup<String>.single(
                semanticLabel: l10n.categoryLabel,
                value: state.categoryCode ?? '',
                onChanged: (code) =>
                    cubit.selectCategory(code.isEmpty ? null : code),
                options: [
                  for (final category in state.categories)
                    MbChipOption(value: category.code, label: category.name),
                  MbChipOption(value: '', label: l10n.filterAll),
                ],
              ),
              gap,
            ],
            MbSearchSelectField<String>(
              icon: categoryIcon(state.commodity?.categoryCode ?? ''),
              searchHint: l10n.searchProductsHint,
              value: state.commodityId,
              onChanged: cubit.selectCommodity,
              items: [
                for (final c in products)
                  MbSelectItem(
                    value: c.id,
                    label: watchedIds.contains(c.id) ? '★ ${c.name}' : c.name,
                  ),
              ],
            ),
            gap,
            MbSearchSelectField<String>(
              icon: MbIcons.market,
              searchHint: l10n.searchItemsHint,
              label: l10n.stateLabel,
              value: state.stateId ?? '',
              onChanged: (id) => cubit.selectState(id.isEmpty ? null : id),
              items: [
                MbSelectItem(value: '', label: l10n.comparisonAllStates),
                for (final s in state.states)
                  MbSelectItem(value: s.id, label: s.name),
              ],
            ),
            gap,
            if (state.stateId != null && state.districts.isNotEmpty) ...[
              MbSearchSelectField<String>(
                icon: MbIcons.market,
                searchHint: l10n.searchItemsHint,
                label: l10n.districtLabel,
                value: district,
                onChanged: cubit.selectDistrict,
                items: [
                  MbSelectItem(value: '', label: l10n.allDistricts),
                  for (final d in state.districts)
                    MbSelectItem(value: d, label: d),
                ],
              ),
              gap,
            ],
            MarketPicker(
              markets: comparison.availableMarkets,
              selected: comparison.selectedMarketIds.toSet(),
              onChanged: cubit.selectMarkets,
            ),
            gap,
            if (rows.isEmpty)
              MbEmptyView(message: l10n.comparisonEmpty)
            else
              _FilterableMarkets(
                key: ValueKey('${comparison.commodityId}|$district'),
                rows: rows,
                builder: (visible) => MbAppear(
                  child: _CollapsibleTable(
                    nameHeader: l10n.columnMarket,
                    priceHeader: l10n.columnPricePer(comparison.unit),
                    changeHeader: l10n.columnChange,
                    // Always visible when collapsed: the best and the user's own
                    // market, and the one a shared link pointed at.
                    pinned: {
                      ?comparison.bestMarketId,
                      ?comparison.homeMarketId,
                      ?state.highlightMarketId,
                    },
                    rows: [
                      for (final row in visible)
                        (
                          row.marketId,
                          MbPriceRow(
                            name: row.marketName,
                            meta: row.arrivals == null
                                ? null
                                : l10n.arrivals(row.arrivals!),
                            price: formatInr(row.price),
                            change: row.change,
                            changeCurrency: false,
                            best: row.marketId == comparison.bestMarketId,
                            badge: row.marketId == state.highlightMarketId
                                ? MbBadge(
                                    label: l10n.fromLink,
                                    tone: MbBadgeTone.opportunity,
                                  )
                                : null,
                            onShare: () => sharePriceCard(
                              context,
                              PriceShareData(
                                productName: state.commodity?.name ?? '',
                                mandiName: row.marketName,
                                minPrice: row.minPrice,
                                maxPrice: row.maxPrice,
                                modalPrice: row.price,
                                unitSymbol: comparison.unit,
                                recordDate: row.recordDate,
                                source: row.source,
                                link: DeepLinkConfig.productLink(
                                  comparison.commodityId,
                                  mandiId: row.marketId,
                                ),
                              ),
                            ),
                            shareLabel: l10n.sharePrice,
                            onTap: () => context.go(
                              AppRoutes.trendsFor(
                                comparison.commodityId,
                                row.marketId,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            if (best != null) ...[
              gap,
              MbHighlightPanel(
                tone: MbTone.amber,
                label: l10n.bestMarket(best.marketName),
                value: formatInr(best.price),
                unit: '/${comparison.unit}',
                caption: saving == null || saving <= 0
                    ? null
                    : l10n.lowerThanYourMarket(
                        formatInr(saving),
                        home!.marketName,
                      ),
              ),
            ],
            gap,
            MbSourceNote(
              source: comparison.source,
              updated: context.updatedAt(comparison.updatedAt),
            ),
            // Below the data, after the source note: never between prices.
            const AdSlot(placement: PromotionPlacement.marketComparison),
          ],
        ),
        if (state.refreshing) const LinearProgressIndicator(minHeight: 2),
      ],
    );
  }
}

/// Search, sort and filter over the markets of a comparison.
class _FilterableMarkets extends StatelessWidget {
  const _FilterableMarkets({
    super.key,
    required this.rows,
    required this.builder,
  });

  final List<MarketPrice> rows;
  final Widget Function(List<MarketPrice> visible) builder;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final latest = rows
        .map((r) => r.recordDate)
        .reduce((a, b) => a.isAfter(b) ? a : b);
    final prices = [for (final r in rows) r.price]..sort();
    final middle = prices[prices.length ~/ 2];
    return MbFilterableList<MarketPrice>(
      items: rows,
      searchText: (r) => r.marketName,
      searchHint: l10n.searchMarketsHint,
      sorts: [
        MbSort(l10n.sortPriceLow, (a, b) => a.price.compareTo(b.price)),
        MbSort(l10n.sortPriceHigh, (a, b) => b.price.compareTo(a.price)),
        MbSort(l10n.sortName, (a, b) => a.marketName.compareTo(b.marketName)),
        MbSort(l10n.sortNewest, (a, b) => b.recordDate.compareTo(a.recordDate)),
      ],
      filters: [
        MbFilter(l10n.filterLatestDay, (r) => r.recordDate == latest),
        MbFilter(l10n.filterBelowMiddle, (r) => r.price < middle),
      ],
      builder: (_, visible) => builder(visible),
    );
  }
}

/// The comparison table, limited to the first [_collapsedCount] markets with
/// a "Show all" link when there are more (pinned markets always stay).
class _CollapsibleTable extends StatefulWidget {
  const _CollapsibleTable({
    required this.nameHeader,
    required this.priceHeader,
    required this.changeHeader,
    required this.rows,
    required this.pinned,
  });

  final String nameHeader;
  final String priceHeader;
  final String changeHeader;
  final List<(String, MbPriceRow)> rows;
  final Set<String> pinned;

  @override
  State<_CollapsibleTable> createState() => _CollapsibleTableState();
}

class _CollapsibleTableState extends State<_CollapsibleTable> {
  static const _collapsedCount = 10;

  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rows = widget.rows;
    final collapsible = rows.length > _collapsedCount;
    final shown = !collapsible || _expanded
        ? rows
        : [
            for (var i = 0; i < rows.length; i++)
              if (i < _collapsedCount || widget.pinned.contains(rows[i].$1))
                rows[i],
          ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MbPriceTable(
          nameHeader: widget.nameHeader,
          priceHeader: widget.priceHeader,
          changeHeader: widget.changeHeader,
          rows: [for (final (_, row) in shown) row],
        ),
        if (collapsible)
          Align(
            child: MbTextLink(
              label: _expanded
                  ? l10n.comparisonShowFewer
                  : l10n.comparisonShowAll(rows.length),
              onPressed: () => setState(() => _expanded = !_expanded),
            ),
          ),
      ],
    );
  }
}
