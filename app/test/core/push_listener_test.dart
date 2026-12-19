import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mol_bhav/core/notifications/notification_service.dart';
import 'package:mol_bhav/core/notifications/push_listener.dart';

import '../helpers/pump_app.dart';

void main() {
  late StreamController<PushNotice> arrivals;
  late StreamController<String> taps;
  late List<String> opened;

  setUp(() {
    arrivals = StreamController<PushNotice>.broadcast();
    taps = StreamController<String>.broadcast();
    opened = [];
  });

  tearDown(() async {
    await arrivals.close();
    await taps.close();
  });

  Future<void> pump(WidgetTester tester, {String? startedAt}) => tester.pumpApp(
    PushListener(
      arrivals: arrivals.stream,
      taps: taps.stream,
      startedFromNotification: () async => startedAt,
      onOpen: opened.add,
      child: const Scaffold(body: SizedBox.shrink()),
    ),
  );

  testWidgets('shows a notification that arrives while open', (tester) async {
    await pump(tester);

    arrivals.add((
      title: 'Price alert',
      body: 'Onion dropped 5%',
      location: '/markets/trends',
    ));
    await tester.pumpAndSettle();

    expect(find.text('Price alert\nOnion dropped 5%'), findsOneWidget);
    await tester.tap(find.text('View'));
    expect(opened, ['/markets/trends']);
  });

  testWidgets('a tap in the background opens what it is about', (tester) async {
    await pump(tester);

    taps.add('/alerts');
    await tester.pump();

    expect(opened, ['/alerts']);
  });

  testWidgets('starting from a notification opens what it is about', (
    tester,
  ) async {
    await pump(tester, startedAt: '/markets/trends');
    await tester.pump();

    expect(opened, ['/markets/trends']);
  });
}
