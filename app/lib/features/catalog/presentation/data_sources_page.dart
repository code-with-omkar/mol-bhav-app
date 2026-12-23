import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../shared/widgets/mb_app_bar.dart';
import '../../../shared/widgets/mb_icons.dart';
import '../../../shared/widgets/mb_panels.dart';
import '../../../shared/widgets/mb_price.dart';

/// Where the government price data comes from, and that this app is not a
/// government one. Reachable signed out too (Google Play requires both).
class DataSourcesPage extends StatelessWidget {
  const DataSourcesPage({super.key});

  /// Pushed over whatever is showing, so it needs no route or session.
  static Future<void> open(BuildContext context) =>
      Navigator.of(context, rootNavigator: true).push(
        MaterialPageRoute<void>(builder: (_) => const DataSourcesPage()),
      );

  static const sources = [
    (name: 'Agmarknet', url: 'https://agmarknet.gov.in'),
    (
      name: 'Open Government Data Platform India',
      url: 'https://www.data.gov.in',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final t = context.mbText;
    return Scaffold(
      appBar: MbAppBar(title: l10n.dataSourcesTitle),
      body: ListView(
        padding: MbSpacing.screenPadding,
        children: [
          Text(l10n.dataSourcesDisclaimer, style: t.body.copyWith(color: c.ink)),
          const SizedBox(height: MbSpacing.s4),
          Text(l10n.dataSourcesNote, style: t.body.copyWith(color: c.inkMuted)),
          const SizedBox(height: MbSpacing.s5),
          Text(l10n.dataSourcesOfficial, style: t.h2.copyWith(color: c.ink)),
          const SizedBox(height: MbSpacing.s3),
          MbGroup(
            children: [
              for (final s in sources)
                MbListItem(
                  icon: MbIcons.agriculture,
                  title: s.name,
                  subtitle: s.url,
                  onTap: () => launchUrl(
                    Uri.parse(s.url),
                    mode: LaunchMode.externalApplication,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
