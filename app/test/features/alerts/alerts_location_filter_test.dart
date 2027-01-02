import 'package:flutter_test/flutter_test.dart';
import 'package:mol_bhav/core/utils/data_state.dart';
import 'package:mol_bhav/features/alerts/domain/alerts.dart';
import 'package:mol_bhav/features/alerts/presentation/alerts_cubits.dart';
import 'package:mol_bhav/features/markets/domain/markets_entities.dart';
import 'package:mol_bhav/features/markets/presentation/markets_cubits.dart';

void main() {
  AlertItem alert(String id, String? state) => AlertItem(
    id: id,
    kind: AlertKind.signal,
    productName: 'Onion',
    percentChange: 1,
    previousPrice: 1,
    newPrice: 2,
    createdAt: DateTime(2026, 12, 25),
    isUnread: false,
    stateName: state,
  );

  test('alerts show the chosen state, and those without one', () {
    final data = DataState.ready([
      alert('a', 'Maharashtra'),
      alert('b', 'Gujarat'),
      alert('c', null),
    ]);
    final home = AlertsState(data: data, stateName: 'Maharashtra');

    expect(home.visible!.map((a) => a.id), ['a', 'c']);
    expect(home.count(AlertFilter.all), 2);
    expect(AlertsState(data: data).visible!.length, 3);
  });

  MarketComparisonState comparison({String? choice, String home = 'Pune'}) =>
      MarketComparisonState(
        stateId: 'mh',
        homeDistrict: home,
        districtChoice: choice,
        comparison: MarketComparison(
          commodityId: 'onion',
          categoryCode: '',
          unit: 'q',
          availableMarkets: const [],
          selectedMarketIds: const [],
          rows: [
            for (final d in ['Nashik', 'Pune'])
              MarketPrice(
                marketId: d,
                marketName: d,
                districtName: d,
                price: 1,
                recordDate: DateTime(2026, 12, 25),
                source: '',
              ),
          ],
          bestMarketId: null,
          homeMarketId: null,
          source: '',
          updatedAt: DateTime(2026, 12, 25),
        ),
      );

  test('the registered district is preselected when it has prices', () {
    expect(comparison().district, 'Pune');
    expect(comparison(home: 'Satara').district, '');
    expect(comparison(choice: '').district, '');
    expect(comparison(choice: 'Nashik').district, 'Nashik');
  });
}
