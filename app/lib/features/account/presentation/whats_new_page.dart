import 'package:flutter/material.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../shared/widgets/mb_app_bar.dart';
import '../../../shared/widgets/mb_appear.dart';
import '../../../shared/widgets/mb_icons.dart';
import '../../../shared/widgets/mb_panels.dart';
import '../../../shared/widgets/mb_price.dart';

/// What changed in this release, newest release only.
class WhatsNewPage extends StatelessWidget {
  const WhatsNewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final changes = [
      (MbIcons.watchlist, l10n.whatsNewWatchlist),
      (MbIcons.market, l10n.whatsNewLocation),
      (MbIcons.home, l10n.whatsNewHome),
      (MbIcons.estimator, l10n.whatsNewEstimator),
      (MbIcons.plus, l10n.whatsNewAds),
    ];
    return Scaffold(
      appBar: MbAppBar(title: l10n.whatsNewTitle),
      body: ListView(
        padding: MbSpacing.screenPadding,
        children: [
          for (final (i, (icon, text)) in changes.indexed) ...[
            MbAppear(
              index: i,
              child: MbGroup(
                children: [
                  MbListItem(icon: icon, title: text, showChevron: false),
                ],
              ),
            ),
            const SizedBox(height: MbSpacing.s3),
          ],
        ],
      ),
    );
  }
}
