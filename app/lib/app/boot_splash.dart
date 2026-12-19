import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import '../core/branding/branding.dart';
import 'app.dart';

/// Takes over from the native splash (same mark, same size, same colour, so
/// the hand-off is invisible) and plays the brand animation while [boot] runs
/// (Firebase, DI, session restore). Mark only: no text.
///
/// Swaps to [MolBhavApp] once the animation has played AND [boot] has
/// completed, so a fast boot never cuts the animation short and a slow one is
/// never delayed by it. A failed boot shows a retry button instead of
/// crashing on a blank screen.
class BootSplash extends StatefulWidget {
  const BootSplash({super.key, required this.boot});

  /// Must be safe to call again after a failure.
  final Future<void> Function() boot;

  @override
  State<BootSplash> createState() => _BootSplashState();
}

class _BootSplashState extends State<BootSplash> {
  /// Completes when a boot attempt succeeds; the animation waits on it.
  final Completer<void> _booted = Completer<void>();
  bool _failed = false;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    // The mark is drawn in code, so there is nothing to decode: drop the
    // native splash as soon as the first frame is up.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => FlutterNativeSplash.remove(),
    );
    unawaited(_start());
  }

  Future<void> _start() async {
    if (_failed) setState(() => _failed = false);
    try {
      await widget.boot();
      if (!_booted.isCompleted) _booted.complete();
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'boot',
          context: ErrorDescription('while starting the app'),
        ),
      );
      if (mounted) setState(() => _failed = true);
    }
  }

  void _retry() {
    unawaited(_start());
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      switchInCurve: Curves.easeOut,
      child: _done ? const MolBhavApp() : _splash(),
    );
  }

  Widget _splash() {
    // Edge to edge: the status and navigation bars take the same colour, so the
    // whole screen is the brand green while the logo plays.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      key: const ValueKey('boot-splash'),
      value: const SystemUiOverlayStyle(
        statusBarColor: MbBrandPalette.forest,
        systemNavigationBarColor: MbBrandPalette.forest,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Stack(
          fit: StackFit.expand,
          children: [
            MbAnimatedSplash(
              ready: _booted.future,
              onFinished: () {
                if (mounted) setState(() => _done = true);
              },
            ),
            if (_failed)
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 64),
                  // Above MaterialApp there is no Material/Overlay, so no
                  // IconButton or tooltip: a plain, labelled tap target.
                  child: Semantics(
                    button: true,
                    label: 'Retry',
                    child: GestureDetector(
                      onTap: _retry,
                      behavior: HitTestBehavior.opaque,
                      child: const Padding(
                        padding: EdgeInsets.all(12),
                        child: Icon(
                          Icons.refresh_rounded,
                          size: 32,
                          color: MbBrandPalette.lime,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
