import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'mb_brand_palette.dart';
import 'mb_logo_mark.dart';

/// App-load animation (1.4 s), mark only, on the brand green:
///
/// * 0.00 - 0.30  the rupee is written (bars, then the body and leg)
/// * 0.26 - 0.38  the stem grows
/// * 0.30 - 0.62  the two leaves unfold, left first, with a small overshoot
/// * 0.62 - 1.00  one gentle settle
///
/// [onFinished] runs once the animation has played AND [ready] has completed,
/// so the splash never delays the app more than the bootstrap itself does
/// beyond the 1.4 s minimum. With system "reduce motion" the final frame is
/// shown immediately and [onFinished] runs as soon as [ready] completes.
class MbAnimatedSplash extends StatefulWidget {
  const MbAnimatedSplash({
    super.key,
    required this.onFinished,
    this.ready,
    this.background = MbBrandPalette.forest,
    this.markSize = 120,
  });

  /// Runs once, after the animation and [ready] are both done.
  final VoidCallback onFinished;

  /// App bootstrap (restore session, load config). Null means no wait.
  final Future<void>? ready;

  final Color background;

  /// Edge of the mark box. 120 matches `assets/branding/splash_mark_192.png`
  /// used by the native splash, so the hand-off has no jump.
  final double markSize;

  static const Duration duration = Duration(milliseconds: 1400);

  static double interval(double v, double a, double b) =>
      ((v - a) / (b - a)).clamp(0.0, 1.0);

  /// Pose of the mark at animation time [v] (0..1).
  static MbLogoPose poseAt(double v) {
    final left = Curves.easeOutBack.transform(interval(v, 0.30, 0.56));
    final right = Curves.easeOutBack.transform(interval(v, 0.36, 0.62));
    const tilt = 0.35; // radians; leaves start tilted outward and straighten
    return MbLogoPose(
      rupee: interval(v, 0.0, 0.30),
      stem: interval(v, 0.26, 0.38),
      leftLeaf: left,
      rightLeaf: right,
      leftAngle: -tilt * (1 - left.clamp(0.0, 1.0)),
      rightAngle: tilt * (1 - right.clamp(0.0, 1.0)),
    );
  }

  @override
  State<MbAnimatedSplash> createState() => _MbAnimatedSplashState();
}

class _MbAnimatedSplashState extends State<MbAnimatedSplash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: MbAnimatedSplash.duration);
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    unawaited(_run());
  }

  Future<void> _run() async {
    final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final Future<void> animation;
    if (reduceMotion) {
      _controller.value = 1;
      animation = Future<void>.value();
    } else {
      animation = _controller.forward();
    }
    try {
      await Future.wait<void>(<Future<void>>[
        animation,
        widget.ready ?? Future<void>.value(),
      ]);
    } catch (_) {
      // Bootstrap errors are the caller's to handle; never trap the user here.
    }
    if (!mounted) return;
    widget.onFinished();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: widget.background,
      child: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final v = _controller.value;
            final settle = 1 +
                0.04 * math.sin(math.pi * MbAnimatedSplash.interval(v, 0.62, 1.0));
            return Transform.scale(
              scale: settle,
              child: MbLogoMark(
                size: widget.markSize,
                variant: MbLogoVariant.reverse,
                pose: MbAnimatedSplash.poseAt(v),
              ),
            );
          },
        ),
      ),
    );
  }
}
