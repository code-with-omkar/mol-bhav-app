import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../shared/widgets/mb_app_bar.dart';
import '../../../shared/widgets/mb_icons.dart';
import '../../../shared/widgets/mb_panels.dart';
import '../../../shared/widgets/mb_price.dart';
import '../../../shared/widgets/mb_state_views.dart';

/// Credits for the Wikimedia Commons product pictures, which their licences
/// require. Tapping a row opens the picture's page with the full details.
class PhotoCreditsPage extends StatefulWidget {
  const PhotoCreditsPage({super.key});

  @override
  State<PhotoCreditsPage> createState() => _PhotoCreditsPageState();
}

class _PhotoCreditsPageState extends State<PhotoCreditsPage> {
  late final Future<List<Map<String, dynamic>>> _credits = rootBundle
      .loadString('assets/products/credits.json')
      .then((s) => (jsonDecode(s) as List).cast<Map<String, dynamic>>());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: MbAppBar(title: l10n.photoCredits),
      body: FutureBuilder(
        future: _credits,
        builder: (context, snapshot) {
          final credits = snapshot.data;
          if (credits == null) return const MbLoadingView();
          return ListView.builder(
            padding: MbSpacing.screenPadding,
            itemCount: credits.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: MbSpacing.s4),
                  child: Text(
                    l10n.photoCreditsNote,
                    style: context.mbText.body.copyWith(
                      color: context.mbColors.inkMuted,
                    ),
                  ),
                );
              }
              final c = credits[index - 1];
              return MbListItem(
                leading: MbThumb(
                  icon: MbIcons.agriculture,
                  image: 'assets/products/${c['file']}',
                ),
                title: '${c['title']}',
                subtitle: '${c['author']} · ${c['licence']}',
                onTap: () => launchUrl(
                  Uri.parse('${c['source']}'),
                  mode: LaunchMode.externalApplication,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
