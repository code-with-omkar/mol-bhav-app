import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/mb_filterable_list.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/statuses.dart';
import '../../../core/utils/timestamps.dart';
import '../../../shared/widgets/mb_app_bar.dart';
import '../../../shared/widgets/mb_appear.dart';
import '../../../shared/widgets/mb_button.dart';
import '../../../shared/widgets/mb_cards.dart';
import '../../../shared/widgets/mb_icons.dart';
import '../../../shared/widgets/mb_panels.dart';
import '../../../shared/widgets/mb_search_select_field.dart';
import '../../../shared/widgets/mb_select_field.dart';
import '../../../shared/widgets/mb_state_views.dart';
import '../../monetization/presentation/ads/banner_ad_slot.dart';
import '../../catalog/presentation/product_images.dart';
import '../../watchlist/presentation/watchlist_cubit.dart';
import '../domain/alerts.dart';
import 'alerts_cubits.dart';

/// Price signals, spikes and opportunities, newest first.
class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      bottomNavigationBar: const BannerAdSlot(),
      appBar: MbAppBar(
        title: l10n.alertsTitle,
        actions: [
          MbAppBarAction(
            icon: MbIcons.alert,
            label: l10n.myRulesAction,
            onPressed: () => context.push(AppRoutes.alertRules),
          ),
          // Alert settings have no screen in the design yet.
          MbAppBarAction(
            icon: MbIcons.settings,
            label: l10n.alertSettings,
            onPressed: null,
          ),
        ],
      ),
      floatingActionButton: MbButton(
        label: l10n.createAlertAction,
        icon: MbIcons.plus,
        onPressed: () async {
          final cubit = context.read<AlertsCubit>();
          await context.push(AppRoutes.createAlert);
          if (context.mounted) await cubit.load();
        },
      ),
      body: BlocBuilder<AlertsCubit, AlertsState>(
        builder: (context, state) {
          final cubit = context.read<AlertsCubit>();
          final alerts = state.visible;
          final watched = context.select<WatchlistCubit, Set<String>>(
            (w) => {for (final i in w.state.items) i.productCode},
          );
          // Watched products first, then the user's district, then newest.
          int rank(AlertItem a) =>
              (watched.contains(a.productCode) ? 0 : 2) +
              (state.inHomeDistrict(a) ? 0 : 1);
          return RefreshIndicator(
            onRefresh: cubit.load,
            child: ListView(
              padding: MbSpacing.screenPadding,
              children: [
                const BannerAdSlot(position: BannerPosition.top),
                MbSegmentedTabs<AlertFilter>(
                  value: state.filter,
                  onChanged: cubit.selectFilter,
                  options: [
                    // Counts make it obvious what each tab holds.
                    MbTabOption(
                      value: AlertFilter.all,
                      label: _withCount(
                        l10n.filterAll,
                        state.count(AlertFilter.all),
                        alerts,
                      ),
                    ),
                    MbTabOption(
                      value: AlertFilter.signals,
                      label: _withCount(
                        l10n.filterPriceSignals,
                        state.count(AlertFilter.signals),
                        alerts,
                      ),
                    ),
                    MbTabOption(
                      value: AlertFilter.opportunities,
                      label: _withCount(
                        l10n.filterOpportunities,
                        state.count(AlertFilter.opportunities),
                        alerts,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: MbSpacing.s3),
                if (state.stateNames.isNotEmpty) ...[
                  MbSearchSelectField<String>(
                    label: l10n.stateLabel,
                    icon: MbIcons.market,
                    searchHint: l10n.searchItemsHint,
                    value: state.stateName ?? '',
                    onChanged: (v) => cubit.selectState(v.isEmpty ? null : v),
                    items: [
                      MbSelectItem(value: '', label: l10n.allStatesLabel),
                      for (final s in state.stateNames)
                        MbSelectItem(value: s, label: s),
                    ],
                  ),
                  const SizedBox(height: MbSpacing.s3),
                ],
                if (state.data.status == LoadStatus.failure)
                  MbErrorView(failure: state.data.failure!, onRetry: cubit.load)
                else if (alerts == null)
                  const SizedBox(height: 240, child: MbLoadingView())
                else if (alerts.isEmpty &&
                    state.stateName != null &&
                    (state.data.data?.isNotEmpty ?? false))
                  MbEmptyView(
                    message: l10n.alertsStateEmpty,
                    actionLabel: l10n.alertsShowAllStates,
                    onAction: () => cubit.selectState(null),
                  )
                else if (alerts.isEmpty)
                  MbEmptyView(
                    message: state.filter == AlertFilter.opportunities
                        ? l10n.opportunitiesEmpty
                        : l10n.alertsEmpty,
                  )
                else
                  MbFilterableList<AlertItem>(
                    items: alerts,
                    searchText: (a) =>
                        '${a.productName} ${a.locationName ?? ''}',
                    searchHint: l10n.searchMarketsHint,
                    minItems: 2,
                    sorts: [
                      MbSort(l10n.sortWatchlistFirst, (a, b) {
                        final byRank = rank(a).compareTo(rank(b));
                        return byRank != 0
                            ? byRank
                            : b.createdAt.compareTo(a.createdAt);
                      }),
                      MbSort(
                        l10n.sortNewest,
                        (a, b) => b.createdAt.compareTo(a.createdAt),
                      ),
                      MbSort(
                        l10n.sortOldest,
                        (a, b) => a.createdAt.compareTo(b.createdAt),
                      ),
                      MbSort(
                        l10n.sortRise,
                        (a, b) => b.percentChange.compareTo(a.percentChange),
                      ),
                      MbSort(
                        l10n.sortFall,
                        (a, b) => a.percentChange.compareTo(b.percentChange),
                      ),
                    ],
                    filters: [
                      MbFilter(l10n.priceUp, (a) => a.percentChange > 0),
                      MbFilter(l10n.priceDown, (a) => a.percentChange < 0),
                      // One chip per market, so a buyer can narrow to theirs.
                      for (final market in {
                        for (final a in alerts)
                          if ((a.locationName ?? '').isNotEmpty)
                            a.locationName!,
                      }.take(8))
                        MbFilter(market, (a) => a.locationName == market),
                    ],
                    builder: (_, visible) => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final (i, alert) in visible.indexed) ...[
                          MbAppear(
                            key: ValueKey(alert.id),
                            index: i,
                            child: _AlertTile(alert: alert),
                          ),
                          const SizedBox(height: MbSpacing.s3),
                        ],
                      ],
                    ),
                  ),
                // Keeps the last card clear of the "Create alert" button.
                const SizedBox(height: 72),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// `Opportunities (3)` once loaded; the plain label while loading.
String _withCount(String label, int count, List<AlertItem>? loaded) =>
    loaded == null ? label : '$label ($count)';

class _AlertTile extends StatelessWidget {
  const _AlertTile({required this.alert});

  final AlertItem alert;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final opportunityId = alert.opportunityId;
    final percent = formatPercent(alert.percentChange.abs());
    final location = alert.locationName;
    final rose = alert.percentChange >= 0;
    return MbAlertCard(
      image: productImageAsset(alert.productCode),
      variant: switch (alert.kind) {
        AlertKind.signal => MbAlertVariant.signal,
        AlertKind.spike => MbAlertVariant.spike,
        AlertKind.opportunity => MbAlertVariant.opportunity,
      },
      kind: switch (alert.kind) {
        AlertKind.signal => l10n.kindSignal,
        AlertKind.spike => l10n.kindSpike,
        AlertKind.opportunity => l10n.kindOpportunity,
      },
      unread: alert.isUnread,
      time: context.timestamp(alert.createdAt),
      title: alert.kind == AlertKind.opportunity && location != null
          ? l10n.opportunityTitle(alert.productName, percent, location)
          : location == null
          ? (rose
                ? l10n.alertRose(alert.productName, percent)
                : l10n.alertDropped(alert.productName, percent))
          : rose
          ? l10n.alertRoseIn(alert.productName, percent, location)
          : l10n.alertDroppedIn(alert.productName, percent, location),
      details: [
        ...alert.kind == AlertKind.opportunity
            ? [
                l10n.opportunityHomePrice(
                  alert.homeLocationName ?? '—',
                  formatInr(alert.previousPrice),
                ),
                l10n.opportunityLandedPrice(formatInr(alert.newPrice)),
              ]
            : [
                l10n.alertPreviousPrice(formatInr(alert.previousPrice)),
                l10n.alertCurrentPrice(formatInr(alert.newPrice)),
              ],
        // The market has not reported lately: say when, and what it was.
        if (alert.isStaleAt(DateTime.now()) && alert.lastPrice != null)
          l10n.alertLastUpdate(
            formatDayMonth(
              alert.priceDate!,
              Localizations.localeOf(context).languageCode,
            ),
            formatInr(alert.lastPrice!),
          ),
      ],
      channel: switch (alert.channel) {
        AlertChannel.whatsapp => l10n.sentOnWhatsApp,
        AlertChannel.push => l10n.sentAsPush,
        null => null,
      },
      actionLabel: opportunityId == null
          ? null
          : alert.kind == AlertKind.opportunity
          ? l10n.viewDetails
          : l10n.viewOpportunity,
      onAction: opportunityId == null
          ? null
          : () => context.push(AppRoutes.opportunity(opportunityId)),
    );
  }
}
