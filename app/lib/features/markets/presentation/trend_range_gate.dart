import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/ads/rewarded_ad_player.dart';
import '../../../core/di/injection.dart';
import '../../../core/l10n/l10n.dart';
import '../../account/presentation/profile_cubit.dart';
import '../domain/markets_entities.dart';

/// The 90-day and 1-year trend ranges are unlocked by watching an ad: one view
/// opens both for a day. Pro users and screens without ads never see the gate.
/// Kept on the device: it is a nudge, not a security boundary.
class TrendRangeGate {
  TrendRangeGate._();

  static const _key = 'trends.longRangeUnlockedUntil';
  static const _lifetime = Duration(hours: 24);

  static bool needsUnlock(TrendRange range) =>
      range == TrendRange.quarter || range == TrendRange.year;

  static bool isUnlocked(SharedPreferences prefs) {
    final until = prefs.getInt(_key);
    return until != null && DateTime.now().millisecondsSinceEpoch < until;
  }

  /// Asks to watch an ad; true once the long ranges are open.
  static Future<bool> unlock(BuildContext context) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final profile = context.read<ProfileCubit>();
    final go = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l10n.trendUnlockTitle),
        content: Text(l10n.trendUnlockBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(l10n.cancelAction),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l10n.trendUnlockWatch),
          ),
        ],
      ),
    );
    if (go != true) return false;
    await profile.ensureLoaded();
    final outcome = await getIt<RewardedAdPlayer>().play(
      userId: profile.state.data?.userId ?? '',
      customData: 'trend-history',
    );
    // No ad to show (video is off, no inventory, offline) must not lock the
    // user out of a screen they can reach any other way.
    final opened =
        outcome == RewardedAdOutcome.earned ||
        outcome == RewardedAdOutcome.noFill;
    if (!opened) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.trendUnlockFailed)));
      return false;
    }
    final prefs = getIt<SharedPreferences>();
    await prefs.setInt(
      _key,
      DateTime.now().add(_lifetime).millisecondsSinceEpoch,
    );
    return true;
  }
}
