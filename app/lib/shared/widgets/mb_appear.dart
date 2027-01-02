import 'package:flutter/material.dart';

/// Fades [child] in while it slides up a little, once, when first shown.
/// [index] staggers neighbours. Does nothing when the phone's "remove
/// animations" setting is on.
class MbAppear extends StatelessWidget {
  const MbAppear({super.key, this.index = 0, required this.child});

  final int index;
  final Widget child;

  static const _duration = 280;
  static const _step = 60;

  /// Later items arrive together, so a long list is never slow to read.
  static const _maxSteps = 6;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return child;
    final delay = _step * index.clamp(0, _maxSteps);
    final total = _duration + delay;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delay / total, 1, curve: Curves.easeOutCubic),
      child: child,
      builder: (_, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 14 * (1 - t)),
          child: child,
        ),
      ),
    );
  }
}
