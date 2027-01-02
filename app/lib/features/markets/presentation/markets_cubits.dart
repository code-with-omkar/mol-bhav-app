import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failure.dart';
import '../../../core/utils/data_state.dart';
import '../../../core/utils/statuses.dart';
import '../../account/presentation/profile_cubit.dart';
import '../../catalog/domain/catalog.dart';
import '../../watchlist/presentation/watchlist_cubit.dart';
import '../domain/mandi_prices.dart';
import '../domain/markets_entities.dart';
import '../domain/markets_repository.dart';

class MarketComparisonState extends Equatable {
  const MarketComparisonState({
    this.status = LoadStatus.initial,
    this.failure,
    this.commodities = const [],
    this.categories = const [],
    this.categoryCode,
    this.commodityId,
    this.comparison,
    this.refreshing = false,
    this.highlightMarketId,
    this.states = const [],
    this.stateId,
    this.districtChoice,
    this.homeDistrict = '',
  });

  /// District picked on screen; `null` follows the profile, `''` shows all.
  final String? districtChoice;

  /// The district the user registered with.
  final String homeDistrict;

  /// Districts that have a price in the current comparison.
  List<String> get districts => {
    for (final r in comparison?.rows ?? const <MarketPrice>[])
      if (r.districtName.isNotEmpty) r.districtName,
  }.toList()..sort();

  /// The district shown: the choice, else the user's own when it has prices.
  String get district {
    if (stateId == null) return '';
    final wanted = (districtChoice ?? homeDistrict).toLowerCase();
    return districts.where((d) => d.toLowerCase() == wanted).firstOrNull ?? '';
  }

  final List<LocationOption> states;

  /// The state being compared; `null` is the cheapest across all states.
  final String? stateId;

  final LoadStatus status;
  final Failure? failure;
  final List<Commodity> commodities;

  /// Category chips, the user's own procurement categories first.
  final List<CatalogCategory> categories;

  /// Selected category; `null` shows every category's products.
  final String? categoryCode;
  final String? commodityId;
  final MarketComparison? comparison;

  /// A new commodity or market set is loading over the current result.
  final bool refreshing;

  /// The mandi a deep link named, badged in the table so the person who
  /// followed the link sees which row the sender meant.
  final String? highlightMarketId;

  /// The products the category chips currently allow through.
  List<Commodity> get visibleCommodities => categoryCode == null
      ? commodities
      : [
          for (final c in commodities)
            if (c.categoryCode == categoryCode) c,
        ];

  Commodity? get commodity =>
      commodities.where((c) => c.id == commodityId).firstOrNull;

  MarketComparisonState copyWith({
    LoadStatus? status,
    Failure? failure,
    List<Commodity>? commodities,
    List<CatalogCategory>? categories,
    ValueGetter<String?>? categoryCode,
    String? commodityId,
    MarketComparison? comparison,
    bool? refreshing,
    String? highlightMarketId,
    List<LocationOption>? states,
    ValueGetter<String?>? stateId,
    bool clearComparison = false,
    ValueGetter<String?>? districtChoice,
    String? homeDistrict,
  }) => MarketComparisonState(
    districtChoice: districtChoice != null
        ? districtChoice()
        : this.districtChoice,
    homeDistrict: homeDistrict ?? this.homeDistrict,
    status: status ?? this.status,
    failure: failure,
    commodities: commodities ?? this.commodities,
    categories: categories ?? this.categories,
    categoryCode: categoryCode != null ? categoryCode() : this.categoryCode,
    commodityId: commodityId ?? this.commodityId,
    comparison: clearComparison ? null : comparison ?? this.comparison,
    states: states ?? this.states,
    stateId: stateId != null ? stateId() : this.stateId,
    refreshing: refreshing ?? false,
    highlightMarketId: highlightMarketId ?? this.highlightMarketId,
  );

  @override
  List<Object?> get props => [
    status,
    failure,
    commodities,
    categories,
    categoryCode,
    commodityId,
    comparison,
    refreshing,
    highlightMarketId,
    states,
    stateId,
    districtChoice,
    homeDistrict,
  ];
}

@injectable
class MarketComparisonCubit extends Cubit<MarketComparisonState> {
  MarketComparisonCubit(
    this._getCommodities,
    this._getComparison,
    this._catalog,
    this._profile,
    this._locations,
    this._watchlist,
  ) : super(const MarketComparisonState()) {
    // The Markets tab stays alive between visits: follow profile category
    // changes instead of showing the categories it was first opened with.
    _profileSub = _profile.stream.listen((_) => _onProfile());
  }

  final GetCommodities _getCommodities;
  final GetMarketComparison _getComparison;
  final CatalogRepository _catalog;
  final ProfileCubit _profile;
  final GetMandiPrices _locations;
  final WatchlistCubit _watchlist;
  late final StreamSubscription<Object?> _profileSub;

  /// The profile's categories the chips were last built from.
  List<String>? _loadedCodes;

  void _onProfile() {
    final codes = _profile.state.data?.categoryCodes;
    final loaded = _loadedCodes;
    if (codes == null || loaded == null || listEquals(codes, loaded)) return;
    // Keep the open product only while its category is still the user's.
    final current = state.commodity;
    unawaited(
      load(
        commodityId: current != null && codes.contains(current.categoryCode)
            ? current.id
            : null,
      ),
    );
  }

  @override
  Future<void> close() {
    _profileSub.cancel();
    return super.close();
  }

  /// Opens on [commodityId], else the first commodity of [categoryCode],
  /// else the first commodity of the user's own first category.
  /// [highlightMarketId] comes from a shared deep link.
  Future<void> load({
    String? commodityId,
    String? categoryCode,
    String? highlightMarketId,
  }) async {
    emit(
      state.copyWith(
        status: LoadStatus.loading,
        highlightMarketId: highlightMarketId,
      ),
    );
    await Future.wait([_profile.ensureLoaded(), _watchlist.ensureLoaded()]);
    final (result, categoryResult) = await (
      _getCommodities(),
      _catalog.getCategories(),
    ).wait;
    if (isClosed) return;
    final commodities = result.fold((_) => null, (list) => list);
    if (commodities == null) {
      emit(
        state.copyWith(
          status: LoadStatus.failure,
          failure: result.fold((f) => f, (_) => null),
        ),
      );
      return;
    }
    final catalog = categoryResult.fold(
      (_) => const <CatalogCategory>[],
      (list) => list,
    );
    _loadedCodes = _profile.state.data?.categoryCodes;
    final requested = commodities.where((c) => c.id == commodityId).firstOrNull;
    // Only the user's own categories — plus whatever a deep link or Home tile
    // explicitly opened, so a shared price still lands on that price. Without
    // the catalog (its fetch failed) there is nothing to scope by.
    final allowed = {
      for (final c in userCategories(
        catalog,
        _profile.state.data?.categoryCodes ?? const <String>[],
      ))
        c.code,
      ?requested?.categoryCode,
      ?categoryCode,
    };
    final scoped = catalog.isEmpty
        ? commodities
        : [
            for (final c in commodities)
              if (allowed.contains(c.categoryCode)) c,
          ];
    final categories = _orderCategories([
      for (final c in catalog)
        if (allowed.contains(c.code)) c,
    ], scoped);
    // A watched product opens first: of the asked category, else any.
    final watchedIds = {for (final i in _watchlist.state.items) i.commodityId};
    final watched = scoped
        .where(
          (c) =>
              watchedIds.contains(c.id) &&
              (categoryCode == null || c.categoryCode == categoryCode),
        )
        .firstOrNull;
    // The route's category wins, then the opened commodity's, then the user's own.
    var selected =
        categoryCode ??
        requested?.categoryCode ??
        watched?.categoryCode ??
        categories.firstOrNull?.code;
    final initial =
        requested ??
        watched ??
        scoped.where((c) => c.categoryCode == selected).firstOrNull ??
        scoped.firstOrNull;
    // A category with nothing in it would show an empty picker: fall back to All.
    if (initial != null && initial.categoryCode != selected) selected = null;
    if (initial == null) {
      emit(
        state.copyWith(
          status: LoadStatus.ready,
          commodities: scoped,
          categories: categories,
          categoryCode: () => selected,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        commodities: scoped,
        categories: categories,
        categoryCode: () => selected,
        commodityId: initial.id,
      ),
    );
    await _chooseState(initial.id, highlightMarketId);
    if (isClosed) return;
    await _compare(initial.id, null);
    if (isClosed) return;
    // Opened by default (no link, no chosen product) on the user's own state, but
    // this product has no prices there: show every state, not an empty screen.
    final shown = state.comparison;
    if (requested == null &&
        highlightMarketId == null &&
        state.stateId != null &&
        shown != null &&
        shown.rows.isEmpty &&
        shown.availableMarkets.isEmpty) {
      await selectState(null);
    }
  }

  /// Opens on the state of a linked market, else keeps the state already
  /// chosen, else the user's own state.
  Future<void> _chooseState(String commodityId, String? marketId) async {
    var states = state.states;
    final first = states.isEmpty;
    if (first) {
      final result = await _locations.states();
      if (isClosed) return;
      states = result.fold((_) => const <LocationOption>[], (list) => list);
    }
    String? linked;
    if (marketId != null) {
      final result = await _getComparison.stateOf(commodityId, marketId);
      if (isClosed) return;
      linked = result.fold((_) => null, (name) => name);
    }
    final profile = _profile.state.data;
    final chosen =
        states.where((s) => s.name == linked).firstOrNull?.id ??
        (first
            ? states.where((s) => s.id == profile?.stateId).firstOrNull?.id ??
                  states
                      .where((s) => s.name == profile?.stateName)
                      .firstOrNull
                      ?.id
            : state.stateId);
    emit(
      state.copyWith(
        states: states,
        stateId: () => chosen,
        homeDistrict: profile?.districtName ?? '',
      ),
    );
  }

  /// `null` compares the cheapest markets of all states.
  Future<void> selectState(String? stateId) async {
    final id = state.commodityId;
    if (id == null || stateId == state.stateId) return;
    emit(
      state.copyWith(
        status: LoadStatus.loading,
        stateId: () => stateId,
        districtChoice: () => null,
        clearComparison: true,
      ),
    );
    await _compare(id, null);
  }

  /// `''` shows every district of the state.
  void selectDistrict(String district) =>
      emit(state.copyWith(districtChoice: () => district));

  /// `null` selects every category. Moves to that category's first product
  /// when the current one isn't in it.
  Future<void> selectCategory(String? code) async {
    if (code == state.categoryCode) return;
    emit(state.copyWith(categoryCode: () => code));
    final current = state.commodity;
    if (code == null || current?.categoryCode == code) return;
    final first = state.visibleCommodities.firstOrNull;
    if (first == null) return;
    await selectCommodity(first.id);
  }

  Future<void> selectCommodity(String id) async {
    if (id == state.commodityId) return;
    emit(state.copyWith(commodityId: id, refreshing: true));
    await _compare(id, null);
  }

  /// The user's own procurement categories first, then any extra one a link
  /// opened — and only categories that actually have products to show.
  List<CatalogCategory> _orderCategories(
    List<CatalogCategory> categories,
    List<Commodity> commodities,
  ) {
    final stocked = {for (final c in commodities) c.categoryCode};
    final mine = _profile.state.data?.categoryCodes ?? const <String>[];
    final available = [
      for (final c in categories)
        if (stocked.contains(c.code)) c,
    ];
    return [
      for (final code in mine) ...available.where((c) => c.code == code),
      for (final c in available)
        if (!mine.contains(c.code)) c,
    ];
  }

  Future<void> selectMarkets(Set<String> marketIds) async {
    final id = state.commodityId;
    if (id == null || marketIds.isEmpty) return;
    emit(state.copyWith(refreshing: true));
    await _compare(id, marketIds.toList());
  }

  /// Shows the cached comparison at once and keeps [MarketComparisonState.refreshing]
  /// on until the live one arrives.
  Future<void> _compare(String commodityId, List<String>? marketIds) async {
    final stateId = state.stateId;
    await for (final next in revalidate(
      _getComparison(commodityId, stateId: stateId, marketIds: marketIds),
    )) {
      // A newer choice of product or state wins over a slow earlier one.
      if (isClosed ||
          state.commodityId != commodityId ||
          state.stateId != stateId) {
        return;
      }
      final comparison = next.data;
      if (next.status == LoadStatus.failure && comparison == null) {
        emit(state.copyWith(status: LoadStatus.failure, failure: next.failure));
      } else if (comparison != null) {
        emit(
          state.copyWith(
            status: LoadStatus.ready,
            comparison: comparison,
            refreshing: next.isLoading,
          ),
        );
      }
    }
  }
}

class PriceTrendsState extends Equatable {
  const PriceTrendsState({
    this.range = TrendRange.month,
    this.data = const DataState(),
  });

  final TrendRange range;
  final DataState<PriceTrend> data;

  @override
  List<Object?> get props => [range, data];
}

@injectable
class PriceTrendsCubit extends Cubit<PriceTrendsState> {
  PriceTrendsCubit(this._getTrend) : super(const PriceTrendsState());

  final GetPriceTrend _getTrend;
  String? _commodityId;
  String? _marketId;
  int _selectToken = 0;

  String? get commodityId => _commodityId;
  String? get marketId => _marketId;

  Future<void> load(String commodityId, String marketId) {
    _commodityId = commodityId;
    _marketId = marketId;
    return _fetch();
  }

  /// Another product and/or market, keeping the range. The old chart stays
  /// until the new one arrives.
  Future<void> select({String? commodityId, String? marketId}) async {
    final newCommodity = commodityId ?? _commodityId;
    var newMarket = marketId ?? _marketId;
    if (newCommodity == _commodityId && newMarket == _marketId) return;
    final token = ++_selectToken;
    // A new product may not trade in the market on screen, which left an
    // empty chart. Move to a market that has a price for it.
    if (marketId == null &&
        newCommodity != null &&
        newCommodity != _commodityId) {
      final found = await _getTrend.marketFor(
        newCommodity,
        preferredMarketId: _marketId,
        likeCommodityId: _commodityId,
      );
      // Superseded by a later tap, or the screen is gone.
      if (isClosed || token != _selectToken) return;
      newMarket = found.fold((_) => newMarket, (id) => id ?? newMarket);
    }
    // Related markets belong to one product: a new product starts from its
    // own data, not from the old product's market list.
    _commodityId = newCommodity;
    _marketId = newMarket;
    return _fetch();
  }

  Future<void> selectRange(TrendRange range) {
    if (range == state.range) return Future.value();
    emit(PriceTrendsState(range: range, data: state.data));
    return _fetch();
  }

  Future<void> retry() => _fetch();

  Future<void> _fetch() async {
    final commodityId = _commodityId, marketId = _marketId;
    if (commodityId == null || marketId == null) return;
    final range = state.range;
    emit(
      PriceTrendsState(
        range: range,
        data: DataState.loading(data: state.data.data),
      ),
    );
    final result = await _getTrend(commodityId, marketId, range);
    // Stale when the range, product or market changed meanwhile.
    if (isClosed ||
        state.range != range ||
        _commodityId != commodityId ||
        _marketId != marketId) {
      return;
    }
    emit(PriceTrendsState(range: range, data: DataState.fromResult(result)));
  }
}

@injectable
class BuyingOpportunityCubit extends Cubit<DataState<BuyingOpportunity>> {
  BuyingOpportunityCubit(this._getOpportunity) : super(const DataState());

  final GetBuyingOpportunity _getOpportunity;
  String? _id;

  Future<void> load(String id) async {
    _id = id;
    emit(const DataState.loading());
    emit(DataState.fromResult(await _getOpportunity(id)));
  }

  Future<void> retry() async {
    if (_id != null) await load(_id!);
  }

  /// Recalculates the saving for another order size (on this screen only).
  void setQuantity(num quantity) {
    final current = state.data;
    if (current == null || quantity <= 0) return;
    emit(DataState.ready(current.withQuantity(quantity)));
  }
}
