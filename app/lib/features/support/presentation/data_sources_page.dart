import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/settings/weather_feature.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../shared/widgets/mb_app_bar.dart';
import '../../../shared/widgets/mb_icons.dart';
import '../../../shared/widgets/mb_panels.dart';
import '../../../shared/widgets/mb_price.dart';

/// A public source of government information shown in the app.
@immutable
class DataSource {
  const DataSource({required this.name, required this.url});

  /// Proper noun, not translated.
  final String name;
  final String url;
}

/// Only sources the app really uses: keep in step with the API's ingestion and
/// weather adapters, and with `docs/PlayStore/listing-*.md`.
const governmentDataSources = <DataSource>[
  DataSource(name: 'Agmarknet', url: 'https://agmarknet.gov.in'),
  DataSource(
    name: 'Open Government Data Platform India',
    url: 'https://www.data.gov.in',
  ),
  if (weatherEnabled)
    DataSource(
      name: 'India Meteorological Department',
      url: 'https://mausam.imd.gov.in',
    ),
];

/// The non-affiliation notice and links to the official sources, as Google
/// Play's Misleading Claims policy asks. Works without a session.
class DataSourcesPage extends StatelessWidget {
  const DataSourcesPage({super.key});

  static Future<void> open(BuildContext context) => Navigator.of(
    context,
    rootNavigator: true,
  ).push(MaterialPageRoute<void>(builder: (_) => const DataSourcesPage()));

  Future<void> _openLink(BuildContext context, String url) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = context.l10n.linkOpenFailed;
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } on Object {
      // No browser to hand the link to.
      opened = false;
    }
    if (!opened) {
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final body = context.mbText.body.copyWith(color: context.mbColors.ink);
    return Scaffold(
      appBar: MbAppBar(title: l10n.dataSourcesTitle),
      body: ListView(
        padding: MbSpacing.screenPadding,
        children: [
          Text(l10n.governmentDisclaimer, style: body),
          const SizedBox(height: MbSpacing.s4),
          Text(l10n.dataSourcesIntro, style: body),
          const SizedBox(height: MbSpacing.s4),
          MbGroup(
            children: [
              for (final source in governmentDataSources)
                MbListItem(
                  icon: MbIcons.report,
                  title: source.name,
                  subtitle: source.url,
                  onTap: () => _openLink(context, source.url),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
