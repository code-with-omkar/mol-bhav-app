import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';

import '../core/di/injection.dart';
import '../core/l10n/l10n.dart';
import '../core/locale/app_language.dart';
import '../core/locale/locale_cubit.dart';
import '../core/notifications/notification_service.dart';
import '../core/notifications/push_listener.dart';
import '../core/permissions/first_run_permissions.dart';
import '../core/router/app_router.dart';
import '../core/session/session_manager.dart';
import '../core/session/token_renewal.dart';
import '../core/theme/app_theme.dart';
import '../features/account/presentation/profile_cubit.dart';
import '../features/billing/presentation/subscription_tier_sync.dart';
import '../core/session/admin_mode.dart';
import '../features/app_features/presentation/feature_switches_cubit.dart';
import '../features/app_notice/presentation/app_notice_cubit.dart';
import '../features/app_version/presentation/app_version_cubit.dart';
import '../features/app_version/presentation/update_gate.dart';
import '../features/price_status/presentation/price_data_status_cubit.dart';
import '../features/watchlist/presentation/watchlist_cubit.dart';
import '../features/weather/presentation/weather_cubit.dart';

class MolBhavApp extends StatefulWidget {
  const MolBhavApp({super.key});

  @override
  State<MolBhavApp> createState() => _MolBhavAppState();
}

class _MolBhavAppState extends State<MolBhavApp> with WidgetsBindingObserver {
  final GoRouter _router = createAppRouter(
    getIt<SessionManager>(),
    getIt<AdminMode>(),
    getIt<FirstRunPermissions>(),
  );
  final SubscriptionTierSync _tierSync = SubscriptionTierSync(
    getIt<ProfileCubit>(),
    getIt<TokenRenewal>(),
    getIt<SessionManager>(),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Before anything else: is this build still allowed to run?
    getIt<AppVersionCubit>().load();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // A Pro subscription may have lapsed while the app was in the background.
      _tierSync.recheck();
      // An admin may have raised the minimum version meanwhile.
      getIt<AppVersionCubit>().load();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // App-wide cubits: every screen sees the same language, profile and
    // watchlist, so a change on one screen shows on all.
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<LocaleCubit>()),
        BlocProvider.value(value: getIt<ProfileCubit>()),
        BlocProvider.value(value: getIt<WatchlistCubit>()),
        BlocProvider.value(value: getIt<WeatherCubit>()),
        BlocProvider.value(value: getIt<PriceDataStatusCubit>()),
        BlocProvider.value(value: getIt<AppNoticeCubit>()),
        BlocProvider.value(value: getIt<FeatureSwitchesCubit>()),
        BlocProvider.value(value: getIt<AppVersionCubit>()),
      ],
      child: BlocBuilder<LocaleCubit, AppLanguage>(
        builder: (context, language) => MaterialApp.router(
          // The name follows the app language: MolBhav, or मोलभाव in Hindi and Marathi.
          onGenerateTitle: (context) => context.l10n.appTitle,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          locale: language.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          routerConfig: _router,
          // Over every screen, sign-in included.
          builder: (context, child) => UpdateGate(
            session: getIt<SessionManager>(),
            child: PushListener(
              arrivals: getIt<NotificationService>().arrivals,
              taps: getIt<NotificationService>().taps,
              startedFromNotification:
                  getIt<NotificationService>().startedFromNotification,
              onOpen: _router.go,
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}
