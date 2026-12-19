import 'package:flutter_test/flutter_test.dart';
import 'package:mol_bhav/core/notifications/push_location.dart';
import 'package:mol_bhav/core/router/app_routes.dart';

void main() {
  test('a product at a market opens its price trend there', () {
    expect(
      pushLocation({'productId': 'p1', 'mandiId': 'm1'}),
      AppRoutes.trendsFor('p1', 'm1'),
    );
  });

  test('a product without a market opens its market comparison', () {
    expect(
      pushLocation({'productId': 'p1'}),
      AppRoutes.marketsFor(commodityId: 'p1'),
    );
  });

  test('anything else opens the alerts', () {
    expect(pushLocation(const {}), AppRoutes.alerts);
    expect(pushLocation({'productId': '', 'mandiId': 'm1'}), AppRoutes.alerts);
    expect(pushLocation({'productId': 7}), AppRoutes.alerts);
  });
}
