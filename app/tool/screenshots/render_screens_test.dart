// Offline Play Store screenshot renderer.
//
// Builds the app's real screens with fixed sample data and the app's real
// fonts, and writes 1200x2000 PNGs that docs/PlayStore/make-screenshots.js
// frames. No tablet, API or network is used.
//
//   flutter test tool/screenshots/render_screens_test.dart --dart-define=LANG=mr
//
// LANG is en, hi or mr. Output goes to docs/PlayStore/raw-new/<name>-<lang>.png.
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mol_bhav/core/di/injection.dart';
import 'package:mol_bhav/core/error/result.dart';
import 'package:mol_bhav/core/l10n/l10n.dart';
import 'package:mol_bhav/features/catalog/domain/catalog.dart';
import 'package:mol_bhav/features/markets/presentation/price_trends_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mol_bhav/features/account/domain/account.dart';
import 'package:mol_bhav/features/account/presentation/profile_cubit.dart';
import 'package:mol_bhav/core/theme/app_theme.dart';
import 'package:mol_bhav/shared/widgets/mb_bottom_nav.dart';
import 'package:mol_bhav/shared/widgets/mb_icons.dart';
import 'package:mol_bhav/core/utils/data_state.dart';
import 'package:mol_bhav/core/utils/statuses.dart';
import 'package:mol_bhav/features/markets/domain/mandi_prices.dart';
import 'package:mol_bhav/features/markets/domain/markets_entities.dart';
import 'package:mol_bhav/features/markets/presentation/market_comparison_page.dart';
import 'package:mol_bhav/features/markets/presentation/buying_opportunity_page.dart';
import 'package:mol_bhav/features/markets/presentation/markets_cubits.dart';
import 'package:mol_bhav/features/tools/domain/tools.dart';
import 'package:mol_bhav/features/tools/presentation/cost_estimator_page.dart';
import 'package:mol_bhav/features/tools/presentation/tools_cubits.dart';
import 'package:mol_bhav/features/watchlist/presentation/watchlist_cubit.dart';

const _lang = String.fromEnvironment('LANG', defaultValue: 'mr');

/// Output folder, relative to the app folder the test runs in.
const _out = '../docs/PlayStore/raw-new';

const _statusBar = Color(0xFF1F6F4A);

class _MockOpportunityCubit extends MockCubit<DataState<BuyingOpportunity>>
    implements BuyingOpportunityCubit {}

class _MockProfileCubit extends MockCubit<DataState<AccountProfile>>
    implements ProfileCubit {}

class _MockTrendsCubit extends MockCubit<PriceTrendsState>
    implements PriceTrendsCubit {}

/// The trends screen asks the catalog for the products to switch between.
class _FakeCatalog implements CatalogRepository {
  @override
  Future<Result<List<CatalogCategory>>> getCategories() async => const Ok([]);

  @override
  Future<Result<List<CatalogProduct>>> getProducts(
    String categoryCode, {
    String search = '',
  }) async => const Ok([]);

  @override
  Future<Result<CatalogProductDetail>> getProduct(String id) =>
      throw UnimplementedError();
}

class _MockEstimatorCubit extends MockCubit<CostEstimatorState>
    implements CostEstimatorCubit {}

class _MockComparisonCubit extends MockCubit<MarketComparisonState>
    implements MarketComparisonCubit {}

class _MockWatchlistCubit extends MockCubit<WatchlistState>
    implements WatchlistCubit {}

Future<void> _loadFont(String family, String path) async {
  final bytes = File(path).readAsBytesSync();
  final loader = FontLoader(family)
    ..addFont(Future.value(ByteData.sublistView(Uint8List.fromList(bytes))));
  await loader.load();
}

/// The app's type system with the downloaded font files: Manrope for Latin,
/// Noto Sans Devanagari for Hindi and Marathi, shaped with the Hindi rules
/// exactly like the app does.
TextStyle _fonts(TextStyle base, {bool deva = false}) {
  final weight = (base.fontWeight ?? FontWeight.w400).value.toDouble();
  return base.copyWith(
    fontFamily: deva ? 'NotoSansDevanagari' : 'Manrope',
    fontFamilyFallback: const ['NotoSansDevanagari'],
    fontVariations: [FontVariation('wght', weight)],
    locale: const Locale('hi'),
  );
}

Widget _app(Widget child) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light(fonts: _fonts),
    locale: Locale(_lang),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: child,
  );
}

/// Draws [child] on a 1200x2000 phone canvas with a status bar on top and a
/// gesture bar below, like the tablet screenshots, and writes the PNG.
Future<void> _shoot(
  WidgetTester tester,
  String name,
  Widget child, {
  int? navIndex,
  Future<void> Function(WidgetTester tester)? interact,
}) async {
  tester.view.physicalSize = const Size(1200, 2000);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(tester.view.reset);

  // A Pro account: no ad slots in the images.
  final profile = _MockProfileCubit();
  when(profile.ensureLoaded).thenAnswer((_) async {});
  whenListen(
    profile,
    const Stream<DataState<AccountProfile>>.empty(),
    initialState: const DataState.ready(
      AccountProfile(
        name: 'Omkar Jagtap',
        phoneNumberMasked: '+91 *****',
        userId: 'u1',
        businessTypeName: 'Trader',
        districtName: 'Pune',
        stateName: 'Maharashtra',
        categoryCodes: ['agriculture'],
        categoryNames: ['Agriculture'],
        isPro: true,
        pushEnabled: true,
        whatsappEnabled: false,
      ),
    ),
  );

  final key = GlobalKey();
  await tester.pumpWidget(
    BlocProvider<ProfileCubit>.value(
      value: profile,
      child: RepaintBoundary(
        key: key,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            children: [
              Container(height: 18, color: _statusBar),
              Expanded(child: _app(_withNav(child, navIndex))),
              Container(height: 20, color: Colors.black),
            ],
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle(const Duration(milliseconds: 200));
  await interact?.call(tester);
  // Asset images decode outside the test clock; give them time, then redraw.
  await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 1)));
  await tester.pumpAndSettle(const Duration(milliseconds: 200));

  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final bytes = await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2.0);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  });
  Directory(_out).createSync(recursive: true);
  File('$_out/$name-$_lang.png').writeAsBytesSync(bytes!);
}

/// The app shell's bottom bar under [child], for the screens that live in it.
Widget _withNav(Widget child, int? index) {
  if (index == null) return child;
  return Builder(
    builder: (context) {
      final l10n = context.l10n;
      return Column(
        children: [
          Expanded(child: child),
          Material(
            child: MbBottomNav(
              currentIndex: index,
              onSelect: (_) {},
              items: [
                MbNavItem(icon: MbIcons.home, label: l10n.navHome),
                MbNavItem(icon: MbIcons.markets, label: l10n.navMarkets),
                MbNavItem(icon: MbIcons.watchlist, label: l10n.navWatchlist),
                MbNavItem(icon: MbIcons.alert, label: l10n.navAlerts),
                MbNavItem(icon: MbIcons.more, label: l10n.navMore),
              ],
            ),
          ),
        ],
      );
    },
  );
}

void main() {
  setUpAll(() async {
    await _loadFont('Manrope', 'tool/fonts/Manrope.ttf');
    await _loadFont('NotoSansDevanagari', 'tool/fonts/NotoSansDevanagari.ttf');
    // Material icon glyphs (the sort arrows) come from the Flutter SDK.
    final root =
        Platform.environment['FLUTTER_ROOT'] ??
        'C:/Users/Omkar/develop/flutter';
    await _loadFont(
      'MaterialIcons',
      '$root/bin/cache/artifacts/material_fonts/materialicons-regular.otf',
    );
  });

  testWidgets('04 opportunity', (tester) async {
    final cubit = _MockOpportunityCubit();
    final opportunity = BuyingOpportunity(
      id: 'opp-1',
      commodityId: 'amla',
      commodityName: _t('Amla', 'आंवला', 'आवळा'),
      categoryCode: 'agriculture',
      productCode: 'amla-nelli-kai',
      quantity: 500,
      quantityUnit: 'kg',
      deliverTo: _t(
        'Pune, Maharashtra',
        'पुणे, महाराष्ट्र',
        'पुणे, महाराष्ट्र',
      ),
      priceUnit: 'kg',
      markets: [
        MarketRefPrice(
          marketId: 'm1',
          marketName: 'Dehradoon APMC',
          price: 13.5,
        ),
        MarketRefPrice(
          marketId: 'm2',
          marketName: _t('Pune(Moshi)', 'पुणे (मोशी)', 'पुणे (मोशी)'),
          price: 30,
        ),
      ],
      bestMarketId: 'm1',
      referenceMarketId: 'm2',
      potentialDifference: 8250,
      source: 'Agmarknet',
      updatedAt: DateTime(2026, 12, 17, 12),
    );
    final state = DataState<BuyingOpportunity>.ready(opportunity);
    whenListen(
      cubit,
      const Stream<DataState<BuyingOpportunity>>.empty(),
      initialState: state,
    );
    await _shoot(
      tester,
      '04-opportunity',
      BlocProvider<BuyingOpportunityCubit>.value(
        value: cubit,
        child: const BuyingOpportunityPage(),
      ),
    );
  });

  testWidgets('05 estimator', (tester) async {
    final cubit = _MockEstimatorCubit();
    final tomato = EstimatorMaterial(
      id: 'tomato',
      name: _t('Tomato', 'टमाटर', 'टोमॅटो'),
      categoryCode: 'agriculture',
      unit: const NamedOption(id: 'kg', name: 'kg'),
    );
    const quantity = 500;
    final average =
        _mandis.map((m) => m.modal).reduce((a, b) => a + b) / _mandis.length;
    final cheapest = _mandis.first;
    final estimate = Estimate(
      requirementId: 'req-1',
      estimatedCost: cheapest.modal * quantity,
      quantity: quantity,
      lowestPrice: cheapest.modal,
      lowestSourceName: cheapest.name,
      averagePrice: average,
      savings: (average - cheapest.modal) * quantity,
      benchmarks: [
        for (final m in _mandis)
          Benchmark(
            name: m.name,
            price: m.modal,
            estimatedCost: m.modal * quantity,
            isLowest: m == cheapest,
            recordDate: _priceDate,
          ),
      ],
      updatedAt: _priceDate,
    );
    final state = CostEstimatorState(
      categories: const DataState.ready([
        NamedOption(id: 'agriculture', name: 'Agriculture'),
      ]),
      categoryCode: 'agriculture',
      materials: DataState.ready([tomato]),
      materialId: 'tomato',
      states: [
        LocationOption(
          id: 'mh',
          name: _t('Maharashtra', 'महाराष्ट्र', 'महाराष्ट्र'),
        ),
      ],
      stateId: 'mh',
      districts: const DataState.ready([]),
      quantityText: '500',
      freightText: '2',
      handlingText: '300',
      estimate: DataState.ready(estimate),
    );
    whenListen(
      cubit,
      const Stream<CostEstimatorState>.empty(),
      initialState: state,
    );
    await _shoot(
      tester,
      '05-estimator',
      BlocProvider<CostEstimatorCubit>.value(
        value: cubit,
        child: const CostEstimatorPage(),
      ),
      // The inputs are typed by the person, so type what the state holds.
      interact: (tester) async {
        final fields = find.byType(TextField);
        await tester.enterText(fields.at(0), '500');
        await tester.enterText(fields.at(1), '2');
        await tester.enterText(fields.at(2), '300');
        FocusManager.instance.primaryFocus?.unfocus();
        await tester.pumpAndSettle();
      },
    );
  });

  testWidgets('03 trends', (tester) async {
    SharedPreferences.setMockInitialValues({});
    if (!getIt.isRegistered<CatalogRepository>()) {
      getIt.registerSingleton<CatalogRepository>(_FakeCatalog());
    }
    if (!getIt.isRegistered<SharedPreferences>()) {
      getIt.registerSingleton<SharedPreferences>(
        await SharedPreferences.getInstance(),
      );
    }
    final cubit = _MockTrendsCubit();
    final watchlist = _MockWatchlistCubit();
    // Real Solapur tomato prices, 20 Nov - 19 Dec 2026 (date, modal, min, max).
    const series = [
      ['2026-11-20', 13, 3, 20],
      ['2026-11-23', 15, 4, 25],
      ['2026-11-25', 13, 3, 20],
      ['2026-11-26', 12, 3, 20],
      ['2026-11-27', 12, 3, 20],
      ['2026-11-28', 10, 3, 16],
      ['2026-11-30', 9, 3, 15],
      ['2026-12-01', 7, 4, 11],
      ['2026-12-03', 8, 3, 13],
      ['2026-12-05', 10, 5, 15],
      ['2026-12-07', 10, 2, 15],
      ['2026-12-08', 9, 2, 13],
      ['2026-12-09', 8, 2, 12],
      ['2026-12-10', 9, 4, 13],
      ['2026-12-11', 9, 3, 13.5],
      ['2026-12-14', 9, 4, 13],
      ['2026-12-15', 9, 3, 14],
      ['2026-12-16', 12, 4, 20],
      ['2026-12-17', 10, 3, 16],
      ['2026-12-18', 9, 3, 14],
      ['2026-12-19', 8, 3, 12],
    ];
    final solapur = _mandis.firstWhere((m) => m.id == 'solapur');
    final trend = PriceTrend(
      commodityName: _t('Tomato', 'टमाटर', 'टोमॅटो'),
      marketName: solapur.name,
      unit: 'kg',
      source: 'Agmarknet',
      points: [
        for (final r in series)
          TrendSample(
            date: DateTime.parse(r[0] as String),
            value: r[1] as num,
            min: r[2] as num,
            max: r[3] as num,
          ),
      ],
      min: 7,
      modal: 10,
      max: 15,
      related: [
        for (final m in _mandis)
          if (m.id != 'solapur')
            RelatedMarketPrice(
              marketId: m.id,
              marketName: m.name,
              price: m.modal,
              unit: 'kg',
              percent: null,
            ),
      ],
    );
    final state = PriceTrendsState(data: DataState.ready(trend));
    whenListen(
      cubit,
      const Stream<PriceTrendsState>.empty(),
      initialState: state,
    );
    when(() => cubit.commodityId).thenReturn('tomato');
    when(() => cubit.marketId).thenReturn('solapur');
    whenListen(
      watchlist,
      const Stream<WatchlistState>.empty(),
      initialState: const WatchlistState(),
    );
    await _shoot(
      tester,
      '03-trends',
      MultiBlocProvider(
        providers: [
          BlocProvider<PriceTrendsCubit>.value(value: cubit),
          BlocProvider<WatchlistCubit>.value(value: watchlist),
        ],
        child: const PriceTrendsPage(
          commodityId: 'tomato',
          marketId: 'solapur',
        ),
      ),
      navIndex: 1,
    );
  });

  testWidgets('02 compare', (tester) async {
    final cubit = _MockComparisonCubit();
    final watchlist = _MockWatchlistCubit();
    final rows = [
      for (final m in _mandis)
        MarketPrice(
          marketId: m.id,
          marketName: m.name,
          price: m.modal,
          minPrice: m.min,
          maxPrice: m.max,
          recordDate: _priceDate,
          source: 'Agmarknet',
        ),
    ];
    final comparison = MarketComparison(
      commodityId: 'tomato',
      categoryCode: 'agriculture',
      unit: 'kg',
      availableMarkets: [
        for (final r in rows) MarketRef(id: r.marketId, name: r.marketName),
      ],
      selectedMarketIds: [for (final r in rows) r.marketId],
      rows: rows,
      bestMarketId: 'kalmeshwar',
      homeMarketId: 'pune',
      source: 'Agmarknet',
      updatedAt: _priceDate,
    );
    final tomato = Commodity(
      id: 'tomato',
      name: _t('Tomato', 'टमाटर', 'टोमॅटो'),
      categoryCode: 'agriculture',
    );
    final state = MarketComparisonState(
      status: LoadStatus.ready,
      commodities: [tomato],
      commodityId: 'tomato',
      comparison: comparison,
      states: [
        LocationOption(
          id: 'mh',
          name: _t('Maharashtra', 'महाराष्ट्र', 'महाराष्ट्र'),
        ),
      ],
      stateId: 'mh',
    );
    whenListen(
      cubit,
      const Stream<MarketComparisonState>.empty(),
      initialState: state,
    );
    whenListen(
      watchlist,
      const Stream<WatchlistState>.empty(),
      initialState: const WatchlistState(),
    );
    await _shoot(
      tester,
      '02-compare',
      MultiBlocProvider(
        providers: [
          BlocProvider<MarketComparisonCubit>.value(value: cubit),
          BlocProvider<WatchlistCubit>.value(value: watchlist),
        ],
        child: const MarketComparisonPage(),
      ),
      navIndex: 1,
    );
  });
}

/// Real Tomato prices in Maharashtra markets on 2026-12-19, read from the live
/// database, cheapest first. The renderer shows them as sample data.
final _priceDate = DateTime(2026, 12, 19, 12);

class _Mandi {
  const _Mandi(
    this.id,
    this.en,
    this.hi,
    this.mr,
    this.modal,
    this.min,
    this.max,
  );

  final String id;
  final String en;
  final String hi;
  final String mr;
  final num modal;
  final num min;
  final num max;

  String get name => _t(en, hi, mr);
}

const _mandis = [
  _Mandi(
    'kalmeshwar',
    'APMC Kalmeshwar',
    'कलमेश्वर मंडी',
    'कळमेश्वर बाजार समिती',
    5.25,
    3.15,
    6,
  ),
  _Mandi(
    'sambhajinagar',
    'APMC Chattrapati Sambhajinagar',
    'छत्रपति संभाजीनगर मंडी',
    'छत्रपती संभाजीनगर बाजार समिती',
    6,
    4,
    8,
  ),
  _Mandi(
    'jalgaon',
    'APMC Jalgaon',
    'जलगांव मंडी',
    'जळगाव बाजार समिती',
    7,
    5,
    10,
  ),
  _Mandi(
    'solapur',
    'Solapur APMC',
    'सोलापुर मंडी',
    'सोलापूर बाजार समिती',
    8,
    3,
    12,
  ),
  _Mandi('pune', 'Pune(Moshi)', 'पुणे (मोशी)', 'पुणे (मोशी)', 9, 8, 10),
];

String _t(String en, String hi, String mr) => switch (_lang) {
  'hi' => hi,
  'mr' => mr,
  _ => en,
};
