import 'package:flutter/material.dart';

import '../../core/branding/branding.dart';

/// The MolBhav mark (rupee with a sprout). Mark only: the brand rules keep the
/// name off the app's own screens. `color` on light surfaces, `reverse` on the
/// green hero band. Kept under its old name so every call site picks up the
/// new logo.
class MbWordmark extends StatelessWidget {
  const MbWordmark({
    super.key,
    this.size = 32,
    this.onHero = false,
    this.alignment = Alignment.centerLeft,
  });

  final double size;
  final bool onHero;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final box = size * 1.4;
    return Align(
      alignment: alignment,
      widthFactor: 1,
      heightFactor: 1,
      child: MbLogoMark(
        size: box,
        variant: onHero ? MbLogoVariant.reverse : MbLogoVariant.color,
        semanticLabel: 'MolBhav',
      ),
    );
  }
}
