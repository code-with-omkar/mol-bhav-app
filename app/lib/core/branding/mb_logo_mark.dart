import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'mb_brand_palette.dart';

/// Colour treatment of the mark.
enum MbLogoVariant {
  /// Gradient green rupee, amber and lime leaves. For light backgrounds.
  color,

  /// Cream-to-lime rupee with amber and lime leaves. For green or dark
  /// backgrounds (splash, launcher, dark theme).
  reverse,

  /// One flat colour (see `monoColor`). For buttons, tabs, notifications.
  mono,
}

/// How much of the mark is drawn, and how the leaves are posed.
///
/// All progress values run from 0 (hidden) to 1 (complete). Leaf scales may
/// exceed 1 for an overshoot. Angles are in radians around the leaf base.
@immutable
class MbLogoPose {
  const MbLogoPose({
    this.rupee = 1,
    this.stem = 1,
    this.leftLeaf = 1,
    this.rightLeaf = 1,
    this.leftAngle = 0,
    this.rightAngle = 0,
  });

  final double rupee;
  final double stem;
  final double leftLeaf;
  final double rightLeaf;
  final double leftAngle;
  final double rightAngle;

  /// The finished mark.
  static const MbLogoPose complete = MbLogoPose();

  @override
  bool operator ==(Object other) =>
      other is MbLogoPose &&
      other.rupee == rupee &&
      other.stem == stem &&
      other.leftLeaf == leftLeaf &&
      other.rightLeaf == rightLeaf &&
      other.leftAngle == leftAngle &&
      other.rightAngle == rightAngle;

  @override
  int get hashCode =>
      Object.hash(rupee, stem, leftLeaf, rightLeaf, leftAngle, rightAngle);
}

/// Geometry of the mark in a 96 x 96 unit box. Identical to the SVG assets
/// in `assets/svg`, so the app and the exported files never drift apart.
abstract final class MbLogoGeometry {
  static const double unit = 96;

  /// The ink spans y 6 to 95.7; shifting up by this much centres it.
  static const double inkShiftY = -2.85;

  static const double rupeeStrokeWidth = 2.7 * 3.3;
  static const double stemStrokeWidth = 5;

  static const Offset leafBase = Offset(48, 27);

  static final Path stem = Path()
    ..moveTo(48, 34)
    ..lineTo(48, 22);

  static final Path leafLeft = Path()
    ..moveTo(48, 27)
    ..cubicTo(36, 29, 24, 23, 20, 8)
    ..cubicTo(35, 6, 47, 12, 48, 27)
    ..close();

  static final Path leafRight = Path()
    ..moveTo(48, 27)
    ..cubicTo(58, 29, 68, 24, 72, 12)
    ..cubicTo(60, 9, 50, 14, 48, 27)
    ..close();

  // Rupee strokes: glyph coordinates mapped with translate(15 22) scale(3.3).
  static final Path rupeeBarTop = Path()
    ..moveTo(21.6, 31.9)
    ..lineTo(74.4, 31.9);

  static final Path rupeeBarBottom = Path()
    ..moveTo(21.6, 50.05)
    ..lineTo(74.4, 50.05);

  static final Path rupeeBody = Path()
    ..moveTo(34.8, 31.9)
    ..lineTo(48, 31.9)
    ..cubicTo(62.85, 31.9, 62.85, 58.3, 48, 58.3)
    ..lineTo(34.8, 58.3)
    ..lineTo(66.15, 91.3);
}

/// Paints the MolBhav mark. Use [MbLogoMark] in widget trees.
class MbLogoPainter extends CustomPainter {
  const MbLogoPainter({
    this.variant = MbLogoVariant.color,
    this.monoColor = Colors.white,
    this.pose = MbLogoPose.complete,
  });

  final MbLogoVariant variant;
  final Color monoColor;
  final MbLogoPose pose;

  static double _interval(double value, double begin, double end) =>
      ((value - begin) / (end - begin)).clamp(0.0, 1.0);

  static ui.Shader _gradient(
    double x1,
    double y1,
    double x2,
    double y2,
    Color from,
    Color to,
  ) =>
      ui.Gradient.linear(Offset(x1, y1), Offset(x2, y2), <Color>[from, to]);

  Paint _strokePaint(double width, ui.Shader? shader, Color color) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    if (shader != null) {
      paint.shader = shader;
    } else {
      paint.color = color;
    }
    return paint;
  }

  Paint _fillPaint(ui.Shader? shader, Color color) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    if (shader != null) {
      paint.shader = shader;
    } else {
      paint.color = color;
    }
    return paint;
  }

  void _strokeTrimmed(Canvas canvas, Path path, Paint paint, double t) {
    if (t <= 0) return;
    if (t >= 1) {
      canvas.drawPath(path, paint);
      return;
    }
    for (final metric in path.computeMetrics()) {
      canvas.drawPath(metric.extractPath(0, metric.length * t), paint);
    }
  }

  void _drawLeaf(
    Canvas canvas,
    Path path,
    Paint paint,
    double scale,
    double angle,
  ) {
    if (scale <= 0) return;
    canvas
      ..save()
      ..translate(MbLogoGeometry.leafBase.dx, MbLogoGeometry.leafBase.dy)
      ..rotate(angle)
      ..scale(scale)
      ..translate(-MbLogoGeometry.leafBase.dx, -MbLogoGeometry.leafBase.dy)
      ..drawPath(path, paint)
      ..restore();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final side = math.min(size.width, size.height);
    if (side <= 0) return;

    ui.Shader? rupeeShader;
    ui.Shader? leftShader;
    ui.Shader? rightShader;
    final rupeeColor = monoColor;
    final leftColor = monoColor;
    final rightColor =
        variant == MbLogoVariant.reverse ? MbBrandPalette.limeSoft : monoColor;

    switch (variant) {
      case MbLogoVariant.color:
        rupeeShader = _gradient(15, 92, 76, 26, MbBrandPalette.gradientDeep,
            MbBrandPalette.gradientBright);
        leftShader = _gradient(
            22, 26, 44, 6, MbBrandPalette.amber, MbBrandPalette.amberLight);
        rightShader = _gradient(
            48, 26, 70, 8, MbBrandPalette.forest, MbBrandPalette.limeStrong);
      case MbLogoVariant.reverse:
        rupeeShader = _gradient(
            15, 92, 76, 26, MbBrandPalette.lime, const Color(0xFFFFFFFF));
        leftShader = _gradient(
            22, 26, 44, 6, MbBrandPalette.amber, MbBrandPalette.amberLight);
      case MbLogoVariant.mono:
        break;
    }

    canvas
      ..save()
      ..translate((size.width - side) / 2, (size.height - side) / 2)
      ..scale(side / MbLogoGeometry.unit)
      ..translate(0, MbLogoGeometry.inkShiftY);

    // Rupee: bars and body draw in staggered, so it reads as being written.
    final rupeePaint = _strokePaint(
        MbLogoGeometry.rupeeStrokeWidth, rupeeShader, rupeeColor);
    final top = Curves.easeInOut.transform(_interval(pose.rupee, 0.0, 0.5));
    final bottom = Curves.easeInOut.transform(_interval(pose.rupee, 0.12, 0.62));
    final body = Curves.easeInOut.transform(_interval(pose.rupee, 0.25, 1.0));
    _strokeTrimmed(canvas, MbLogoGeometry.rupeeBarTop, rupeePaint, top);
    _strokeTrimmed(canvas, MbLogoGeometry.rupeeBarBottom, rupeePaint, bottom);
    _strokeTrimmed(canvas, MbLogoGeometry.rupeeBody, rupeePaint, body);

    // Stem and leaves.
    final stemPaint = _strokePaint(
        MbLogoGeometry.stemStrokeWidth, rupeeShader, rupeeColor);
    _strokeTrimmed(canvas, MbLogoGeometry.stem, stemPaint, pose.stem);
    _drawLeaf(canvas, MbLogoGeometry.leafLeft,
        _fillPaint(leftShader, leftColor), pose.leftLeaf, pose.leftAngle);
    _drawLeaf(canvas, MbLogoGeometry.leafRight,
        _fillPaint(rightShader, rightColor), pose.rightLeaf, pose.rightAngle);

    canvas.restore();
  }

  @override
  bool shouldRepaint(MbLogoPainter oldDelegate) =>
      oldDelegate.variant != variant ||
      oldDelegate.monoColor != monoColor ||
      oldDelegate.pose != pose;
}

/// The MolBhav mark (rupee with a sprout). Mark only: do not add the name
/// next to it inside the app.
class MbLogoMark extends StatelessWidget {
  const MbLogoMark({
    super.key,
    this.size = 48,
    this.variant = MbLogoVariant.color,
    this.monoColor = Colors.white,
    this.pose = MbLogoPose.complete,
    this.semanticLabel = 'MolBhav',
  });

  /// Edge of the square box. The ink is about 93 % of this tall.
  final double size;
  final MbLogoVariant variant;

  /// Used only when [variant] is [MbLogoVariant.mono].
  final Color monoColor;
  final MbLogoPose pose;

  /// Pass null when the mark is decorative.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final painted = SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: MbLogoPainter(
          variant: variant,
          monoColor: monoColor,
          pose: pose,
        ),
      ),
    );
    if (semanticLabel == null) return ExcludeSemantics(child: painted);
    return Semantics(label: semanticLabel, image: true, child: painted);
  }
}
