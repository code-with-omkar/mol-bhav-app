import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';


import 'package:mol_bhav/core/branding/branding.dart';

Widget _app(Widget child, {bool reduceMotion = false}) => MaterialApp(
      builder: (context, w) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
        child: w!,
      ),
      home: Scaffold(body: child),
    );

void main() {
  group('MbLogoMark', () {
    testWidgets('renders every variant', (tester) async {
      for (final variant in MbLogoVariant.values) {
        await tester.pumpWidget(
          _app(Center(child: MbLogoMark(size: 96, variant: variant))),
        );
        expect(
          find.descendant(
            of: find.byType(MbLogoMark),
            matching: find.byType(CustomPaint),
          ),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('exposes a semantic label unless decorative', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(_app(const Center(child: MbLogoMark())));
      expect(find.bySemanticsLabel('MolBhav'), findsOneWidget);
      await tester.pumpWidget(
        _app(const Center(child: MbLogoMark(semanticLabel: null))),
      );
      expect(find.bySemanticsLabel('MolBhav'), findsNothing);
      handle.dispose();
    });

    test('pose equality is value based', () {
      expect(const MbLogoPose(), MbLogoPose.complete);
      expect(const MbLogoPose(rupee: .5) == MbLogoPose.complete, isFalse);
    });
  });

  group('MbAnimatedSplash', () {
    test('timeline: empty at 0, complete at 1', () {
      final start = MbAnimatedSplash.poseAt(0);
      expect(start.rupee, 0);
      expect(start.leftLeaf, 0);
      final end = MbAnimatedSplash.poseAt(1);
      expect(end.rupee, 1);
      expect(end.stem, 1);
      expect(end.leftLeaf, closeTo(1, 1e-9));
      expect(end.rightLeaf, closeTo(1, 1e-9));
      expect(end.leftAngle, closeTo(0, 1e-9));
    });

    testWidgets('finishes after the animation AND the bootstrap', (tester) async {
      final ready = Completer<void>();
      var finished = 0;
      await tester.pumpWidget(_app(
        MbAnimatedSplash(ready: ready.future, onFinished: () => finished++),
      ));
      await tester.pump(MbAnimatedSplash.duration + const Duration(milliseconds: 50));
      expect(finished, 0, reason: 'bootstrap is still running');
      ready.complete();
      await tester.pump();
      await tester.pump();
      expect(finished, 1);
    });

    testWidgets('does not wait when there is no bootstrap', (tester) async {
      var finished = 0;
      await tester.pumpWidget(_app(MbAnimatedSplash(onFinished: () => finished++)));
      await tester.pump(MbAnimatedSplash.duration + const Duration(milliseconds: 50));
      await tester.pump();
      expect(finished, 1);
    });

    testWidgets('reduce motion skips the animation', (tester) async {
      var finished = 0;
      await tester.pumpWidget(
        _app(MbAnimatedSplash(onFinished: () => finished++), reduceMotion: true),
      );
      await tester.pump();
      await tester.pump();
      expect(finished, 1);
    });

    testWidgets('still finishes when the bootstrap throws', (tester) async {
      var finished = 0;
      await tester.pumpWidget(_app(MbAnimatedSplash(
        ready: Future<void>.error(StateError('boom'))..ignore(),
        onFinished: () => finished++,
      )));
      await tester.pump(MbAnimatedSplash.duration + const Duration(milliseconds: 50));
      await tester.pump();
      expect(finished, 1);
    });
  });

  group('MbLoader', () {
    test('leaves stay between 0.78 and 1.0 and alternate', () {
      for (var i = 0; i <= 20; i++) {
        final pose = MbLoader.poseAt(i / 20);
        expect(pose.leftLeaf, inInclusiveRange(0.78 - 1e-9, 1.0 + 1e-9));
        expect(pose.rightLeaf, inInclusiveRange(0.78 - 1e-9, 1.0 + 1e-9));
      }
      final quarter = MbLoader.poseAt(.25);
      expect(quarter.leftLeaf, greaterThan(quarter.rightLeaf));
    });

    testWidgets('animates and disposes cleanly', (tester) async {
      await tester.pumpWidget(_app(const Center(child: MbLoader())));
      await tester.pump(const Duration(milliseconds: 700));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(_app(const SizedBox()));
      expect(tester.takeException(), isNull);
    });

    testWidgets('is static with reduce motion', (tester) async {
      await tester.pumpWidget(
        _app(const Center(child: MbLoader()), reduceMotion: true),
      );
      await tester.pump(const Duration(milliseconds: 700));
      expect(tester.takeException(), isNull);
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('button variant is 20 dp', (tester) async {
      await tester.pumpWidget(_app(const Center(child: MbLoader.button())));
      expect(tester.getSize(find.byType(MbLogoMark)), const Size(20, 20));
    });
  });
}
