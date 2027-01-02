import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../../core/cache/cached_api_call.dart';
import '../../../core/cache/response_cache.dart';
import '../../../core/error/result.dart';
import '../../../core/network/api_call.dart';
import '../../../core/network/json.dart';
import '../../catalog/domain/catalog.dart';
import '../../opportunities/data/opportunities_data.dart';
import '../domain/alerts.dart';

/// Alert endpoints:
///
/// - `GET /alerts?page=&pageSize=` → paged `[AlertResponse]`
/// - `GET /alert-rules` → `[AlertRuleResponse]`
/// - `POST /alert-rules` with `CreateAlertRuleRequest`
/// - `POST /alerts/{alertId}/read`
///
/// The Create Alert form's reference data comes from elsewhere:
/// - products from the cached `CatalogRepository`, for the user's categories
/// - states from `GET /market/states` and one state's markets from
///   `GET /market/mandis?stateId=`
abstract interface class AlertsRemoteDataSource {
  Future<List<dynamic>> getAlerts(int page, int pageSize);

  Future<List<dynamic>> getStates();

  /// Every market of one state.
  Future<List<dynamic>> getMandis(String stateId);

  /// The latest price of a product at one mandi (an empty list when none).
  Future<List<dynamic>> getLatestPrices(String productId, String mandiId);

  Future<void> create(Map<String, dynamic> body);

  Future<List<dynamic>> getAlertRules();

  Future<void> updateAlertRule(String id, Map<String, dynamic> body);

  Future<void> deleteAlertRule(String id);
}

@LazySingleton(as: AlertsRemoteDataSource)
class DioAlertsRemoteDataSource implements AlertsRemoteDataSource {
  DioAlertsRemoteDataSource(this._dio);

  final Dio _dio;

  /// The API caps a page at 100, so a state's markets are walked page by page.
  static const _pageSize = 100;
  static const _maxMandiPages = 15;

  @override
  Future<List<dynamic>> getAlerts(int page, int pageSize) async =>
      (await _dio.get<List<dynamic>>(
        '/alerts',
        queryParameters: {'page': page, 'pageSize': pageSize},
      )).data ??
      [];

  @override
  Future<List<dynamic>> getStates() async =>
      (await _dio.get<List<dynamic>>('/market/states')).data ?? [];

  @override
  Future<List<dynamic>> getMandis(String stateId) async {
    final mandis = <dynamic>[];
    for (var page = 1; page <= _maxMandiPages; page++) {
      final rows =
          (await _dio.get<List<dynamic>>(
            '/market/mandis',
            queryParameters: {
              'stateId': stateId,
              'page': page,
              'pageSize': _pageSize,
            },
          )).data ??
          const [];
      mandis.addAll(rows);
      if (rows.length < _pageSize) break;
    }
    return mandis;
  }

  @override
  Future<List<dynamic>> getLatestPrices(
    String productId,
    String mandiId,
  ) async =>
      (await _dio.get<List<dynamic>>(
        '/pricing/latest',
        queryParameters: {'productId': productId, 'locationId': mandiId},
      )).data ??
      [];

  @override
  Future<void> create(Map<String, dynamic> body) =>
      _dio.post<void>('/alert-rules', data: body);

  @override
  Future<List<dynamic>> getAlertRules() async =>
      (await _dio.get<List<dynamic>>('/alert-rules')).data ?? [];

  @override
  Future<void> updateAlertRule(String id, Map<String, dynamic> body) =>
      _dio.put<void>('/alert-rules/$id', data: body);

  @override
  Future<void> deleteAlertRule(String id) =>
      _dio.delete<void>('/alert-rules/$id');
}

@LazySingleton(as: AlertsRepository)
class AlertsRepositoryImpl implements AlertsRepository {
  AlertsRepositoryImpl(
    this._remote,
    this._catalog,
    this._cache,
    this._opportunities,
  );

  final AlertsRemoteDataSource _remote;
  final CatalogRepository _catalog;
  final ResponseCache _cache;
  final OpportunitiesRemoteDataSource _opportunities;

  /// `{alerts: [...], opportunities: [...]}` — v2 added opportunities.
  static const alertsKey = 'alerts.list.v2';
  static const rulesKey = 'alerts.rules';
  static const statesKey = 'alerts.states.v1';
  static String mandisKey(String stateId) => 'alerts.mandis.v2.$stateId';

  /// One cached page for every filter: the filters are applied on the device.
  @override
  Stream<Result<List<AlertItem>>> watchAlerts(AlertFilter filter) =>
      watchCachedApiCall(
        cache: _cache,
        key: alertsKey,
        fetch: () async {
          // Both in flight at once; an alerts failure surfaces as itself.
          final opportunities = _opportunitiesOrNone();
          final alerts = await _remote.getAlerts(1, 50);
          return {'alerts': alerts, 'opportunities': await opportunities};
        },
        parse: (json) {
          final body = json as Map<String, dynamic>;
          final items = [
            ...parseList(body['alerts'] as List<dynamic>, _alertItem),
            ...parseList(
              body['opportunities'] as List<dynamic>? ?? const [],
              _opportunityItem,
            ),
          ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return switch (filter) {
            AlertFilter.all => items,
            AlertFilter.signals => [
              for (final a in items)
                if (a.kind != AlertKind.opportunity) a,
            ],
            AlertFilter.opportunities => [
              for (final a in items)
                if (a.kind == AlertKind.opportunity) a,
            ],
          };
        },
      );

  /// Every catalog product tagged with the category it was fetched under, plus
  /// the states. `CreateAlertCubit` narrows the products to the user's own
  /// categories and loads the markets of one state at a time.
  @override
  Future<Result<AlertOptions>> getOptions() async {
    final categories = await _catalog.getCategories();
    return switch (categories) {
      Err(:final failure) => Err(failure),
      Ok(value: final list) => await _options(list),
    };
  }

  Future<Result<AlertOptions>> _options(
    List<CatalogCategory> categories,
  ) async {
    final (products, states) = await (
      Future.wait([
        for (final category in categories) _catalog.getProducts(category.code),
      ]),
      runCachedApiCall<List<AlertState>>(
        cache: _cache,
        key: statesKey,
        ttl: referenceDataTtl,
        fetch: _remote.getStates,
        parse: (json) => [
          for (final s in json as List<dynamic>)
            AlertState(
              id: (s as Map<String, dynamic>).str('id'),
              name: s.str('name'),
            ),
        ],
      ),
    ).wait;
    return switch (states) {
      Err(:final failure) => Err(failure),
      Ok(value: final list) => Ok(
        AlertOptions(
          products: [
            for (final (i, page) in products.indexed)
              for (final product in page.fold(
                (_) => const <CatalogProduct>[],
                (p) => p,
              ))
                AlertProduct(
                  id: product.id,
                  name: product.name,
                  categoryCode: categories[i].code,
                  unit: product.defaultUnit.symbol,
                ),
          ],
          states: list,
        ),
      ),
    };
  }

  /// A state's markets change rarely: a day-old copy opens the form at once.
  @override
  Future<Result<List<AlertMarket>>> getMarkets(String stateId) =>
      runCachedApiCall<List<AlertMarket>>(
        cache: _cache,
        key: mandisKey(stateId),
        ttl: referenceDataTtl,
        fetch: () => _remote.getMandis(stateId),
        parse: (json) => [
          for (final m in json as List<dynamic>)
            AlertMarket(
              id: (m as Map<String, dynamic>).str('id'),
              name: m.str('name'),
              stateName: m.strOrNull('stateName') ?? '',
            ),
        ],
      );

  @override
  Future<Result<CurrentPrice>> getCurrentPrice(
    String commodityId,
    String marketId,
  ) => runApiCall(() async {
    final rows = [
      for (final r in await _remote.getLatestPrices(commodityId, marketId))
        r as Map<String, dynamic>,
    ];
    // The hint is about the mandi the rule will watch, so anything else would
    // mislead.
    final row = rows
        .where((r) => r.strOrNull('locationId') == marketId)
        .firstOrNull;
    if (row == null) {
      return const CurrentPrice(marketName: '—', price: 0, unit: '—');
    }
    return CurrentPrice(
      marketName: row.str('locationName'),
      price: row.number('modalPrice'),
      unit: row.str('unitSymbol'),
      stateName: row.strOrNull('stateName'),
    );
  });
  @override
  Future<Result<void>> create(NewAlert alert) => _thenDropRules(
    () => _remote.create({
      'productId': alert.commodityId,
      'locationKind': 'Mandi',
      'mandiId': alert.marketId,
      // Rupee conditions are price-level rules; "changes by %" fires on a move
      // either way (it used to be sent as PriceDrop, so rises never alerted).
      'thresholdType': switch (alert.condition) {
        PriceCondition.below => 'PriceBelow',
        PriceCondition.above => 'PriceAbove',
        PriceCondition.percent => 'PriceChange',
      },
      if (alert.condition == PriceCondition.percent)
        'thresholdPercent': alert.value
      else
        'thresholdPrice': alert.value,
    }),
  );

  @override
  Stream<Result<List<AlertRule>>> watchAlertRules() => watchCachedApiCall(
    cache: _cache,
    key: rulesKey,
    fetch: _remote.getAlertRules,
    parse: (json) => parseList(json as List<dynamic>, _alertRule),
  );

  @override
  Future<Result<void>> updateAlertRule(String id, UpdateAlertRuleRequest req) =>
      _thenDropRules(
        () => _remote.updateAlertRule(id, {
          'thresholdType': _thresholdTypeName(req.thresholdType),
          if (req.thresholdPercent != null)
            'thresholdPercent': req.thresholdPercent,
          if (req.thresholdPrice != null) 'thresholdPrice': req.thresholdPrice,
          'isActive': req.isActive,
        }),
      );

  @override
  Future<Result<void>> deleteAlertRule(String id) =>
      _thenDropRules(() => _remote.deleteAlertRule(id));

  /// Runs a rule change, then drops the saved rules so screens reload live.
  Future<Result<void>> _thenDropRules(Future<void> Function() change) async {
    final result = await runApiCall(change);
    if (result is Ok<void>) await _cache.invalidate(const [rulesKey]);
    return result;
  }

  static String _thresholdTypeName(AlertThresholdType type) => switch (type) {
    AlertThresholdType.priceDrop => 'PriceDrop',
    AlertThresholdType.priceSpike => 'PriceSpike',
    AlertThresholdType.priceBelow => 'PriceBelow',
    AlertThresholdType.priceAbove => 'PriceAbove',
    AlertThresholdType.priceChange => 'PriceChange',
  };

  static AlertThresholdType _thresholdTypeFrom(String s) => switch (s) {
    'PriceSpike' => AlertThresholdType.priceSpike,
    'PriceBelow' => AlertThresholdType.priceBelow,
    'PriceAbove' => AlertThresholdType.priceAbove,
    'PriceChange' => AlertThresholdType.priceChange,
    _ => AlertThresholdType.priceDrop,
  };

  static AlertRule _alertRule(Map<String, dynamic> r) {
    final product = r.obj('product');
    final location = r.strOrNull('locationName');
    return AlertRule(
      id: r.str('id'),
      productName: product.str('name'),
      variantName: product.strOrNull('variantName'),
      locationName: location != null && location.isNotEmpty ? location : null,
      thresholdType: _thresholdTypeFrom(r.strOrNull('thresholdType') ?? ''),
      thresholdPercent: r.numberOrNull('thresholdPercent'),
      thresholdPrice: r.numberOrNull('thresholdPrice'),
      unit: r.strOrNull('unit') ?? '',
      isActive: r.flag('isActive'),
      createdAtUtc: r.date('createdAtUtc'),
    );
  }

  /// Opportunities are extra: the inbox still loads without them.
  Future<List<dynamic>> _opportunitiesOrNone() async {
    try {
      return await _opportunities.getOpportunities(1, 20);
    } on Object catch (e) {
      // Logged, not swallowed silently: an empty Opportunities tab otherwise
      // looks the same whether there are none or the call failed.
      debugPrint('Opportunities failed to load: $e');
      return const [];
    }
  }

  /// An opportunity in the inbox: home price → landed price at the cheaper
  /// market, shown as a negative move.
  static AlertItem _opportunityItem(Map<String, dynamic> json) {
    final o = OpportunitiesRepositoryImpl.parseOpportunity(json);
    final best = json['best'] as Map<String, dynamic>?;
    return AlertItem(
      stateName: best?.strOrNull('stateName'),
      districtName: best?.strOrNull('districtName'),
      id: o.id,
      kind: AlertKind.opportunity,
      isUnread: !o.isRead,
      productName: o.displayName,
      productCode: o.productCode,
      percentChange: -o.savingsPercent,
      previousPrice: o.homePrice,
      newPrice: o.landedPrice,
      locationName: o.bestName,
      homeLocationName: o.homeName,
      createdAt: o.detectedAt,
      channel: null,
      opportunityId: o.id,
      priceDate: o.priceDate,
      lastPrice: o.bestPrice,
    );
  }

  static AlertItem _alertItem(Map<String, dynamic> a) {
    final product = a.obj('product');
    final thresholdType = a.strOrNull('thresholdType') ?? '';
    final location = a.strOrNull('locationName');
    final percentChange = a.numberOrNull('percentChange') ?? 0;
    return AlertItem(
      id: a.str('id'),
      stateName: a.strOrNull('stateName'),
      districtName: a.strOrNull('districtName'),
      // An either-way rule takes its kind from the move itself.
      kind:
          thresholdType == 'PriceSpike' ||
              thresholdType == 'PriceAbove' ||
              (thresholdType == 'PriceChange' && percentChange > 0)
          ? AlertKind.spike
          : AlertKind.signal,
      isUnread: !(a.flag('isRead')),
      productName: product.str('name'),
      productCode: product.strOrNull('code') ?? '',
      percentChange: percentChange,
      previousPrice: a.numberOrNull('previousPrice') ?? 0,
      newPrice: a.numberOrNull('newPrice') ?? 0,
      locationName: location != null && location.isNotEmpty ? location : null,
      createdAt: a.date('triggeredAtUtc'),
      channel: null,
      opportunityId: null,
      priceDate: a.strOrNull('priceDate') == null
          ? null
          : DateTime.tryParse(a.str('priceDate')),
      lastPrice: a.numberOrNull('newPrice'),
    );
  }
}
