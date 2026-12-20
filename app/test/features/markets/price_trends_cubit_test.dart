import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mol_bhav/core/error/result.dart';
import 'package:mol_bhav/features/markets/domain/markets_entities.dart';
import 'package:mol_bhav/features/markets/domain/markets_repository.dart';
import 'package:mol_bhav/features/markets/presentation/markets_cubits.dart';

class _MockRepository extends Mock implements MarketsRepository {}

void main() {
  const trend = PriceTrend(
    commodityName: 'Apple',
    marketName: 'Azadpur',
    unit: 'kg',
    source: 'Agmarknet',
    points: [],
    min: 0,
    modal: 0,
    max: 0,
    related: [],
  );

  late _MockRepository repository;
  late PriceTrendsCubit cubit;

  setUpAll(() => registerFallbackValue(TrendRange.month));

  setUp(() {
    repository = _MockRepository();
    when(() => repository.getTrend(any(), any(), any()))
        .thenAnswer((_) async => const Ok(trend));
    cubit = PriceTrendsCubit(GetPriceTrend(repository));
  });

  tearDown(() => cubit.close());

  test('a new product moves to a market that trades it', () async {
    when(
      () => repository.findMarketFor(
        'pear',
        preferredMarketId: 'kolhapur',
        likeCommodityId: 'tomato',
      ),
    ).thenAnswer((_) async => const Ok('azadpur'));
    await cubit.load('tomato', 'kolhapur');

    await cubit.select(commodityId: 'pear');

    expect(cubit.commodityId, 'pear');
    expect(cubit.marketId, 'azadpur');
    verify(() => repository.getTrend('pear', 'azadpur', TrendRange.month))
        .called(1);
  });

  test('keeps the market when it already trades the new product', () async {
    when(
      () => repository.findMarketFor(
        'pear',
        preferredMarketId: 'kolhapur',
        likeCommodityId: 'tomato',
      ),
    ).thenAnswer((_) async => const Ok('kolhapur'));
    await cubit.load('tomato', 'kolhapur');

    await cubit.select(commodityId: 'pear');

    expect(cubit.marketId, 'kolhapur');
  });

  test('an explicit market is not second-guessed', () async {
    await cubit.load('tomato', 'kolhapur');

    await cubit.select(commodityId: 'pear', marketId: 'nashik');

    expect(cubit.marketId, 'nashik');
    verifyNever(
      () => repository.findMarketFor(
        any(),
        preferredMarketId: any(named: 'preferredMarketId'),
        likeCommodityId: any(named: 'likeCommodityId'),
      ),
    );
  });
}
