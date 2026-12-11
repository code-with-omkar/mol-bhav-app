import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'mb_logo_mark.dart';

/// Minimal loading indicator built from the mark: the rupee stays still and
/// the two leaves breathe in turn. Mark only, no name.
///
/// Use for first loads of a page, and `MbLoader.button` inside buttons. Keep
/// skeletons for lists. Stops moving when the system asks to reduce motion.
class MbLoader extends StatefulWidget {
  const MbLoader({
    super.key,
    this.size = 40,
    this.variant = MbLogoVariant.color,
    this.monoColor = Colors.white,
    this.semanticLabel,
  });

  /// 20 dp loader for buttons, drawn in one colour (default: current text
  /// colour is not read; pass the button's foreground colour).
  const MbLoader.button({Key? key, Color color = Colors.white})
      : this(
          key: key,
          size: 20,
          variant: MbLogoVariant.mono,
          monoColor: color,
        );

  final double size;
  final MbLogoVariant variant;
  final Color monoColor;

  /// Read out by screen readers, for example the localised "Loading".
  final String? semanticLabel;

  static const Duration period = Duration(milliseconds: 1300);

  /// Pose of the loader at cycle position [t] (0..1). Public for tests.
  @visibleForTesting
  static MbLogoPose poseAt(double t) {
    final phase = 2 * math.pi * t;
    final left = 0.5 + 0.5 * math.sin(phase);
    final right = 0.5 + 0.5 * math.sin(phase + math.pi);
    return MbLogoPose(
      leftLeaf: 0.78 + 0.22 * left,
      rightLeaf: 0.78 + 0.22 * right,
      leftAngle: -0.07 * math.sin(phase),
      rightAngle: 0.07 * math.sin(phase + math.pi),
    );
  }

  @override
  State<MbLoader> createState() => _MbLoaderState();
}

class _MbLoaderState extends State<MbLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: MbLoader.period);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduceMotion) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final Widget child = RepaintBoundary(
      child: reduceMotion
          ? MbLogoMark(
              size: widget.size,
              variant: widget.variant,
              monoColor: widget.monoColor,
              semanticLabel: null,
            )
          : AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => MbLogoMark(
                size: widget.size,
                variant: widget.variant,
                monoColor: widget.monoColor,
                pose: MbLoader.poseAt(_controller.value),
                semanticLabel: null,
              ),
            ),
    );
    return Semantics(
      label: widget.semanticLabel,
      liveRegion: widget.semanticLabel != null,
      child: child,
    );
  }
}

/// Centred loader for whole pages.
class MbPageLoader extends StatelessWidget {
  const MbPageLoader({super.key, this.size = 48, this.semanticLabel});

  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Center(
        child: MbLoader(size: size, semanticLabel: semanticLabel),
      );
}
