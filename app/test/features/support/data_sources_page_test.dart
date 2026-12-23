import 'package:flutter_test/flutter_test.dart';
import 'package:mol_bhav/features/support/presentation/data_sources_page.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('shows the non-government notice and every source link', (
    tester,
  ) async {
    await tester.pumpApp(const DataSourcesPage());

    expect(find.textContaining('not affiliated'), findsOneWidget);
    for (final source in governmentDataSources) {
      expect(find.text(source.url), findsOneWidget);
    }
  });

  test('every source is an https government address', () {
    for (final source in governmentDataSources) {
      final uri = Uri.parse(source.url);
      expect(uri.scheme, 'https');
      expect(uri.host, endsWith('.gov.in'));
    }
  });
}
