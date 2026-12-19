import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_theme.dart';
import '../../core/theme/mb_dimens.dart';
import 'mb_icon.dart';
import 'mb_panels.dart';
import 'mb_wordmark.dart';

/// Home band on `hero`: wordmark, alerts bell with unread dot, avatar,
/// greeting and name. The content sheet below overlaps it by
/// [overlap] with a `radius-xl` top.
class MbHeroHeader extends StatelessWidget {
  const MbHeroHeader({
    super.key,
    required this.name,
    required this.greeting,
    required this.alertsLabel,
    this.subtitle,
    this.chip,
    this.onChipTap,
    this.unread = false,
    this.onAlerts,
    this.background,
  });

  static const overlap = MbSpacing.s6;

  /// May be empty: the greeting then stands alone.
  final String name;
  final String greeting;
  final String alertsLabel;
  final String? subtitle;

  /// Short profile line in a pill, e.g. `Caterer · Pune, Maharashtra`.
  final String? chip;

  final VoidCallback? onChipTap;
  final bool unread;
  final VoidCallback? onAlerts;

  /// Drawn over the hero art, behind the content (e.g. weather sprites).
  final Widget? background;

  @override
  Widget build(BuildContext context) {
    final c = context.mbColors;
    final t = context.mbText;
    final onHero = c.inkOnHero;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: c.hero,
        child: Stack(
          children: [
            if (background != null) Positioned.fill(child: background!),
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  MbSpacing.s4,
                  MbSpacing.s2,
                  MbSpacing.s4,
                  MbSpacing.s2 + overlap,
                ),
                // A slim bar: logo, alerts and avatar, then one line with the
                // greeting and the location pill.
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 48),
                      child: Row(
                        children: [
                          const MbWordmark(size: 22, onHero: true),
                          const Spacer(),
                          _Bell(
                            label: alertsLabel,
                            unread: unread,
                            onPressed: onAlerts,
                          ),
                          const SizedBox(width: MbSpacing.s2),
                          MbAvatar(name: name),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            // The greeting already ends with a comma.
                            name.isEmpty
                                ? greeting.replaceFirst(RegExp(r',\s*$'), '')
                                : '$greeting $name',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: t.label.copyWith(color: onHero),
                          ),
                        ),
                        if (chip != null) ...[
                          const SizedBox(width: MbSpacing.s2),
                          Flexible(
                            child: GestureDetector(
                              onTap: onChipTap,
                              behavior: HitTestBehavior.opaque,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: onHero.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(
                                    MbRadius.pill,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    MbIcon(
                                      MbIcons.market,
                                      size: 12,
                                      color: onHero,
                                    ),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        chip!,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: t.micro.copyWith(color: onHero),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bell extends StatelessWidget {
  const _Bell({required this.label, required this.unread, this.onPressed});

  final String label;
  final bool unread;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final c = context.mbColors;
    return Stack(
      children: [
        IconButton(
          onPressed: onPressed,
          tooltip: label,
          icon: MbIcon(MbIcons.alert, size: 22, color: c.inkOnHero),
          style: IconButton.styleFrom(
            fixedSize: const Size.square(40),
            minimumSize: const Size.square(40),
            padding: EdgeInsets.zero,
            highlightColor: c.inkOnHero.withValues(alpha: 0.12),
          ),
        ),
        if (unread)
          Positioned(
            top: 13,
            right: 14,
            child: IgnorePointer(
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: c.bhavAmber,
                  shape: BoxShape.circle,
                  border: Border.all(color: c.hero, width: 2),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
