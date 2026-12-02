import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mol_bhav/core/error/failure.dart';
import 'package:mol_bhav/shared/widgets/mb_state_views.dart';

import '../helpers/pump_app.dart';

Future<String> _messageFor(
  WidgetTester tester,
  Failure failure, {
  Locale locale = const Locale('en'),
}) async {
  late String text;
  await tester.pumpApp(
    Builder(
      builder: (context) {
        text = failureMessage(context, failure);
        return const SizedBox.shrink();
      },
    ),
    locale: locale,
  );
  return text;
}

void main() {
  testWidgets('each kind of server problem gets its own plain message', (
    tester,
  ) async {
    expect(
      await _messageFor(tester, const ServerFailure(statusCode: 429)),
      contains('Too many requests'),
    );
    for (final code in [502, 503, 504]) {
      expect(
        await _messageFor(tester, ServerFailure(statusCode: code)),
        contains('unavailable'),
      );
    }
    expect(
      await _messageFor(tester, const ServerFailure(statusCode: 500)),
      contains('our side'),
    );
    expect(
      await _messageFor(tester, const ServerFailure(statusCode: 404)),
      contains('could not find'),
    );
    expect(
      await _messageFor(tester, const ServerFailure(statusCode: 400)),
      contains('Something went wrong'),
    );
  });

  testWidgets('a message the server wrote is shown for a business error', (
    tester,
  ) async {
    expect(
      await _messageFor(
        tester,
        const ServerFailure(statusCode: 404, message: 'No such product.'),
      ),
      'No such product.',
    );
    expect(
      await _messageFor(
        tester,
        const ServerFailure(statusCode: 422, message: 'Already added.'),
      ),
      'Already added.',
    );
  });

  testWidgets('a server fault never shows the server\'s own text', (
    tester,
  ) async {
    expect(
      await _messageFor(
        tester,
        const ServerFailure(statusCode: 500, message: 'NullReference at ...'),
      ),
      isNot(contains('NullReference')),
    );
  });

  testWidgets('the messages exist in Hindi and Marathi', (tester) async {
    const english = 'Too many requests';
    for (final locale in const [Locale('hi'), Locale('mr')]) {
      final text = await _messageFor(
        tester,
        const ServerFailure(statusCode: 429),
        locale: locale,
      );
      expect(text, isNot(contains(english)));
      expect(text, isNotEmpty);
    }
  });

  testWidgets('the not-found page offers a way home', (tester) async {
    var home = 0;
    await tester.pumpApp(Scaffold(body: MbNotFoundView(onHome: () => home++)));

    expect(find.textContaining('Page not found'), findsOneWidget);
    await tester.tap(find.text('Go to Home'));
    expect(home, 1);
  });
}
