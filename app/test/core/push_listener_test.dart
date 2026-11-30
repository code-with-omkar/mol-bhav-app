import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mol_bhav/core/notifications/notification_service.dart';
import 'package:mol_bhav/core/notifications/push_listener.dart';

import '../helpers/pump_app.dart';

void main() {
  late StreamController<PushNotice> arrivals;
  late StreamController<void> taps;
  late int opened;

  setUp(() {
    arrivals = StreamController<PushNotice>.broadcast();
    taps = StreamController<void>.broadcast();
    opened = 0;
  });

  tearDown(() async {
    await arrivals.close();
    await taps.close();
  });

  Future<void> pump(WidgetTester tester, {bool startedByTap = false}) =>
      tester.pumpApp(
        PushListener(
          arrivals: arrivals.stream,
          taps: taps.stream,
          startedFromNotification: () async => startedByTap,
          onOpen: () => opened++,
          child: const Scaffold(body: SizedBox.shrink()),
        ),
      );

  testWidgets('shows a notification that arrives while open', (tester) async {
    await pump(tester);

    arrivals.add((title: 'Price alert', body: 'Onion dropped 5%'));
    await tester.pumpAndSettle();

    expect(find.text('Price alert\nOnion dropped 5%'), findsOneWidget);
    await tester.tap(find.text('View'));
    expect(opened, 1);
  });

  testWidgets('a tap in the background opens the alerts', (tester) async {
    await pump(tester);

    taps.add(null);
    await tester.pump();

    expect(opened, 1);
  });

  testWidgets('starting from a notification opens the alerts', (tester) async {
    await pump(tester, startedByTap: true);
    await tester.pump();

    expect(opened, 1);
  });
}
