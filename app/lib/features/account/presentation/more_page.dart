import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/ads/ad_personalisation.dart';
import '../../../core/di/injection.dart';
import '../../catalog/presentation/photo_credits_page.dart';
import '../../catalog/presentation/when_category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/locale/app_language.dart';
import '../../../core/locale/locale_cubit.dart';
import '../../../core/settings/home_weather_animation_cubit.dart';
import '../../../core/settings/weather_feature.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/session/admin_mode.dart';
import '../../../core/share/deep_link_config.dart';
import '../../support/presentation/data_sources_page.dart';
import '../../app_features/domain/app_features.dart';
import '../../app_features/presentation/feature_switches_cubit.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../core/utils/statuses.dart';
import '../../../shared/widgets/mb_app_bar.dart';
import '../../../shared/widgets/mb_icons.dart';
import '../../../shared/widgets/mb_panels.dart';
import '../../../shared/widgets/mb_price.dart';
import '../../../shared/widgets/mb_state_views.dart';
import '../domain/account.dart';
import 'account_cubits.dart';
import '../../billing/presentation/widgets/subscription_badge.dart';
import 'google_link_tile.dart';
import 'profile_text.dart';

/// Account hub: profile, plan, categories, language, notifications, help.
class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<MoreCubit, MoreState>(
      listener: (context, state) {
        if (state.signedOut) {
          context.go(AppRoutes.login);
        } else if (state.actionFailure != null) {
          showFailureSnackBar(context, state.actionFailure!);
        }
      },
      builder: (context, state) {
        final cubit = context.read<MoreCubit>();
        final profile = state.profile.data;
        return Scaffold(
          appBar: MbAppBar(title: l10n.moreTitle),
          body: switch (state.profile.status) {
            _ when profile != null => _Content(profile: profile),
            LoadStatus.failure => MbErrorView(
              failure: state.profile.failure!,
              onRetry: cubit.retry,
            ),
            _ => const MbLoadingView(),
          },
        );
      },
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.profile});

  final AccountProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<MoreCubit>();
    final language = context.watch<LocaleCubit>().state;
    const gap = SizedBox(height: 14);

    return ListView(
      padding: MbSpacing.screenPadding,
      children: [
        MbGroup(
          children: [
            MbListItem(
              leading: MbAvatar(name: profile.name),
              title: profile.name.isEmpty ? l10n.addYourName : profile.name,
              subtitle: profileSubtitle(context, profile),
              // The edit flow refreshes the shared profile when it saves.
              onTap: () => context.push<bool>(AppRoutes.editProfile),
            ),
          ],
        ),
        gap,
        MbGroup(
          children: [
            if (context.featureOn(AppFeature.subscriptions))
              MbListItem(
                icon: MbIcons.pro,
                iconTone: MbTone.navy,
                title: l10n.mySubscription,
                subtitle: l10n.proSubtitle,
                trailing: const SubscriptionBadge(),
                onTap: () => context.push(AppRoutes.billingSubscription),
              ),
            WhenManyCategories(
              child: MbListItem(
                icon: MbIcons.others,
                title: l10n.myCategories,
                subtitle: profile.categoryNames.isEmpty
                    ? null
                    : profile.categoryNames.join(', '),
                onTap: () => context.push<bool>(AppRoutes.editCategories),
              ),
            ),
            MbListItem(
              icon: MbIcons.language,
              title: l10n.languageLabel,
              value: language.nativeName,
              onTap: () => _pickLanguage(context, language),
            ),
            if (context.featureOn(AppFeature.reports))
              MbListItem(
                icon: MbIcons.report,
                title: l10n.reportsTitle,
                onTap: () => context.push(AppRoutes.reports),
              ),
            // Not in the design's More list: the design gives the cost
            // estimator no entry point, so it is linked here.
            if (context.featureOn(AppFeature.costEstimator))
              MbListItem(
                icon: MbIcons.estimator,
                title: l10n.costEstimatorTitle,
                onTap: () => context.push(AppRoutes.costEstimator),
              ),
            // Regional suppliers and hubs with a Call button (BRD §12).
            WhenCategory(
              code: 'construction',
              child: MbListItem(
                icon: MbIcons.market,
                title: l10n.suppliersTitle,
                subtitle: l10n.suppliersSubtitle,
                onTap: () => context.go(AppRoutes.suppliers),
              ),
            ),
          ],
        ),
        gap,
        MbGroup(
          children: [
            MbListItem(
              icon: MbIcons.shield,
              title: l10n.changePasswordTitle,
              subtitle: l10n.changePasswordSubtitle,
              onTap: () => context.go(AppRoutes.changePassword),
            ),
            // The API refuses to delete an admin account.
            if (!profile.isAdmin)
              MbListItem(
                icon: MbIcons.shield,
                title: l10n.deleteAccountTitle,
                subtitle: l10n.deleteAccountSubtitle,
                onTap: () => context.go(AppRoutes.deleteAccount),
              ),
          ],
        ),
        // Link or unlink Google sign-in (hidden while the server has it off).
        GoogleLinkTile(profile: profile),
        // Admin role is granted only server-side; the API enforces it too.
        if (profile.isAdmin) ...[
          gap,
          MbGroup(
            children: [
              // The guard sends the user to the admin app as soon as the mode flips.
              MbListItem(
                icon: MbIcons.shield,
                iconTone: MbTone.navy,
                title: l10n.adminSwitchToAdminView,
                subtitle: l10n.adminSwitchToAdminViewSubtitle,
                onTap: () => getIt<AdminMode>().switchToAdminView(),
              ),
              MbListItem(
                icon: MbIcons.settings,
                iconTone: MbTone.navy,
                title: l10n.adminSchedulesTitle,
                subtitle: l10n.adminSchedulesSubtitle,
                onTap: () => context.go(AppRoutes.adminSchedules),
              ),
            ],
          ),
        ],
        gap,
        MbGroup(
          children: [
            MbListItem(
              icon: MbIcons.alert,
              title: l10n.notificationSettingsAction,
              onTap: () => context.push(AppRoutes.notificationPreferences),
            ),
            // Consent for ads based on activity: off by default (DPDP), and
            // using the app never depends on it.
            BlocBuilder<AdPersonalisationCubit, bool>(
              bloc: getIt<AdPersonalisationCubit>(),
              builder: (context, personalised) => MbListItem(
                icon: MbIcons.shield,
                title: l10n.adsPersonalisedTitle,
                subtitle: l10n.adsPersonalisedSubtitle,
                showChevron: false,
                trailing: MbToggle(
                  value: personalised,
                  semanticLabel: l10n.adsPersonalisedTitle,
                  onChanged: getIt<AdPersonalisationCubit>().set,
                ),
              ),
            ),
            // Moving clouds/rain/sun behind the Home header; the weather
            // button and forecast stay when it is off.
            if (weatherEnabled)
              BlocBuilder<HomeWeatherAnimationCubit, bool>(
                bloc: getIt<HomeWeatherAnimationCubit>(),
                builder: (context, animate) => MbListItem(
                  leading: const _WeatherIconDisc(),
                  title: l10n.homeWeatherAnimationTitle,
                  subtitle: l10n.homeWeatherAnimationSubtitle,
                  showChevron: false,
                  trailing: MbToggle(
                    value: animate,
                    semanticLabel: l10n.homeWeatherAnimationTitle,
                    onChanged: getIt<HomeWeatherAnimationCubit>().set,
                  ),
                ),
              ),
          ],
        ),
        gap,
        MbGroup(
          children: [
            MbListItem(
              icon: MbIcons.share,
              title: l10n.inviteFriend,
              subtitle: l10n.inviteFriendSubtitle,
              onTap: () => SharePlus.instance.share(
                ShareParams(
                  text:
                      '${l10n.inviteMessage}\n\n'
                      '${DeepLinkConfig.inviteLink(userId: profile.userId)}',
                ),
              ),
            ),
            MbListItem(
              icon: MbIcons.opportunity,
              title: l10n.suggestionBox,
              subtitle: l10n.suggestionBoxSubtitle,
              onTap: () => context.go(AppRoutes.suggestionBox),
            ),
            MbListItem(
              icon: MbIcons.help,
              title: l10n.helpSupport,
              onTap: () => context.go(AppRoutes.helpSupport),
            ),
            MbListItem(
              icon: MbIcons.shield,
              title: l10n.dataSourcesTitle,
              onTap: () => DataSourcesPage.open(context),
            ),
            MbListItem(
              icon: MbIcons.report,
              title: l10n.photoCredits,
              onTap: () => Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute<void>(
                  builder: (_) => const PhotoCreditsPage(),
                ),
              ),
            ),
            MbListItem(
              icon: MbIcons.logout,
              title: l10n.logOut,
              danger: true,
              showChevron: false,
              onTap: cubit.signOut,
            ),
          ],
        ),
      ],
    );
  }
}

Future<void> _pickLanguage(BuildContext context, AppLanguage current) async {
  final cubit = context.read<MoreCubit>();
  final picked = await showModalBottomSheet<AppLanguage>(
    context: context,
    useRootNavigator: true,
    useSafeArea: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(MbRadius.lg)),
    ),
    builder: (sheet) => SafeArea(
      child: SingleChildScrollView(
        padding: MbSpacing.screenPadding,
        child: MbGroup(
          children: [
            for (final language in AppLanguage.values)
              MbListItem(
                title: language.nativeName,
                showChevron: false,
                trailing: language == current
                    ? Icon(Icons.check, color: sheet.mbColors.ink)
                    : null,
                onTap: () => Navigator.of(sheet).pop(language),
              ),
          ],
        ),
      ),
    ),
  );
  if (picked != null) await cubit.selectLanguage(picked);
}

/// Weather icon in the same disc as the design-system list icons (the icon set
/// has no weather glyph).
class _WeatherIconDisc extends StatelessWidget {
  const _WeatherIconDisc();

  @override
  Widget build(BuildContext context) {
    final c = context.mbColors;
    return Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: c.surfaceGreenSoft,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.wb_cloudy_outlined, size: 20, color: c.ink),
    );
  }
}
