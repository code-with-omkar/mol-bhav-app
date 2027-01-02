// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mol_bhav/core/ads/ad_personalisation.dart' as _i977;
import 'package:mol_bhav/core/ads/ad_request_factory.dart' as _i969;
import 'package:mol_bhav/core/ads/interstitial_pacer.dart' as _i1056;
import 'package:mol_bhav/core/ads/mobile_ads_bootstrap.dart' as _i992;
import 'package:mol_bhav/core/ads/rewarded_ad_player.dart' as _i537;
import 'package:mol_bhav/core/auth/google_id_token_source.dart' as _i1046;
import 'package:mol_bhav/core/cache/response_cache.dart' as _i756;
import 'package:mol_bhav/core/di/register_module.dart' as _i678;
import 'package:mol_bhav/core/locale/locale_cubit.dart' as _i243;
import 'package:mol_bhav/core/locale/locale_repository.dart' as _i98;
import 'package:mol_bhav/core/notifications/notification_service.dart' as _i552;
import 'package:mol_bhav/core/payments/razorpay_service.dart' as _i923;
import 'package:mol_bhav/core/permissions/first_run_permissions.dart' as _i599;
import 'package:mol_bhav/core/permissions/location_permission_handler.dart'
    as _i351;
import 'package:mol_bhav/core/session/admin_mode.dart' as _i743;
import 'package:mol_bhav/core/session/session_manager.dart' as _i115;
import 'package:mol_bhav/core/session/token_refresher.dart' as _i444;
import 'package:mol_bhav/core/session/token_renewal.dart' as _i550;
import 'package:mol_bhav/core/settings/home_weather_animation_cubit.dart'
    as _i286;
import 'package:mol_bhav/core/storage/saved_credentials_store.dart' as _i1066;
import 'package:mol_bhav/core/storage/token_storage.dart' as _i411;
import 'package:mol_bhav/core/utils/countdown.dart' as _i1044;
import 'package:mol_bhav/features/account/data/account_data.dart' as _i968;
import 'package:mol_bhav/features/account/domain/account.dart' as _i695;
import 'package:mol_bhav/features/account/presentation/account_cubits.dart'
    as _i957;
import 'package:mol_bhav/features/account/presentation/change_password_cubit.dart'
    as _i85;
import 'package:mol_bhav/features/account/presentation/delete_account_cubit.dart'
    as _i519;
import 'package:mol_bhav/features/account/presentation/profile_cubit.dart'
    as _i736;
import 'package:mol_bhav/features/admin/data/admin_ads_data.dart' as _i580;
import 'package:mol_bhav/features/admin/data/admin_audit_data.dart' as _i740;
import 'package:mol_bhav/features/admin/data/admin_billing_data.dart' as _i1051;
import 'package:mol_bhav/features/admin/data/admin_campaigns_data.dart'
    as _i808;
import 'package:mol_bhav/features/admin/data/admin_categories_data.dart'
    as _i482;
import 'package:mol_bhav/features/admin/data/admin_commodities_data.dart'
    as _i447;
import 'package:mol_bhav/features/admin/data/admin_dashboard_data.dart'
    as _i648;
import 'package:mol_bhav/features/admin/data/admin_ingestion_data.dart'
    as _i688;
import 'package:mol_bhav/features/admin/data/admin_jobs_data.dart' as _i651;
import 'package:mol_bhav/features/admin/data/admin_mandis_data.dart' as _i576;
import 'package:mol_bhav/features/admin/data/admin_markets_data.dart' as _i414;
import 'package:mol_bhav/features/admin/data/admin_products_data.dart' as _i215;
import 'package:mol_bhav/features/admin/data/admin_states_data.dart' as _i909;
import 'package:mol_bhav/features/admin/data/admin_subscriptions_data.dart'
    as _i627;
import 'package:mol_bhav/features/admin/data/admin_suppliers_data.dart'
    as _i367;
import 'package:mol_bhav/features/admin/data/admin_support_data.dart' as _i715;
import 'package:mol_bhav/features/admin/data/admin_units_data.dart' as _i578;
import 'package:mol_bhav/features/admin/data/admin_users_data.dart' as _i799;
import 'package:mol_bhav/features/admin/domain/admin_ads.dart' as _i908;
import 'package:mol_bhav/features/admin/domain/admin_audit.dart' as _i704;
import 'package:mol_bhav/features/admin/domain/admin_billing.dart' as _i555;
import 'package:mol_bhav/features/admin/domain/admin_campaigns.dart' as _i826;
import 'package:mol_bhav/features/admin/domain/admin_categories.dart' as _i629;
import 'package:mol_bhav/features/admin/domain/admin_commodities.dart' as _i195;
import 'package:mol_bhav/features/admin/domain/admin_dashboard.dart' as _i602;
import 'package:mol_bhav/features/admin/domain/admin_ingestion.dart' as _i919;
import 'package:mol_bhav/features/admin/domain/admin_jobs.dart' as _i798;
import 'package:mol_bhav/features/admin/domain/admin_mandis.dart' as _i791;
import 'package:mol_bhav/features/admin/domain/admin_markets.dart' as _i530;
import 'package:mol_bhav/features/admin/domain/admin_products.dart' as _i780;
import 'package:mol_bhav/features/admin/domain/admin_states.dart' as _i590;
import 'package:mol_bhav/features/admin/domain/admin_subscriptions.dart'
    as _i570;
import 'package:mol_bhav/features/admin/domain/admin_suppliers.dart' as _i536;
import 'package:mol_bhav/features/admin/domain/admin_support.dart' as _i73;
import 'package:mol_bhav/features/admin/domain/admin_units.dart' as _i283;
import 'package:mol_bhav/features/admin/domain/admin_users.dart' as _i322;
import 'package:mol_bhav/features/admin/presentation/admin_ads_cubit.dart'
    as _i1072;
import 'package:mol_bhav/features/admin/presentation/admin_audit_cubit.dart'
    as _i1019;
import 'package:mol_bhav/features/admin/presentation/admin_banners_cubit.dart'
    as _i230;
import 'package:mol_bhav/features/admin/presentation/admin_campaign_cubit.dart'
    as _i237;
import 'package:mol_bhav/features/admin/presentation/admin_campaign_form_cubit.dart'
    as _i737;
import 'package:mol_bhav/features/admin/presentation/admin_campaign_list_cubit.dart'
    as _i32;
import 'package:mol_bhav/features/admin/presentation/admin_categories_cubit.dart'
    as _i430;
import 'package:mol_bhav/features/admin/presentation/admin_commodities_cubit.dart'
    as _i759;
import 'package:mol_bhav/features/admin/presentation/admin_coupons_cubit.dart'
    as _i179;
import 'package:mol_bhav/features/admin/presentation/admin_dashboard_cubit.dart'
    as _i83;
import 'package:mol_bhav/features/admin/presentation/admin_features_cubit.dart'
    as _i1012;
import 'package:mol_bhav/features/admin/presentation/admin_mandis_cubit.dart'
    as _i88;
import 'package:mol_bhav/features/admin/presentation/admin_markets_cubit.dart'
    as _i313;
import 'package:mol_bhav/features/admin/presentation/admin_notice_cubit.dart'
    as _i239;
import 'package:mol_bhav/features/admin/presentation/admin_plans_cubit.dart'
    as _i557;
import 'package:mol_bhav/features/admin/presentation/admin_products_cubit.dart'
    as _i479;
import 'package:mol_bhav/features/admin/presentation/admin_states_cubit.dart'
    as _i538;
import 'package:mol_bhav/features/admin/presentation/admin_subscriptions_cubit.dart'
    as _i970;
import 'package:mol_bhav/features/admin/presentation/admin_suppliers_cubit.dart'
    as _i105;
import 'package:mol_bhav/features/admin/presentation/admin_ticket_thread_cubit.dart'
    as _i886;
import 'package:mol_bhav/features/admin/presentation/admin_tickets_cubit.dart'
    as _i253;
import 'package:mol_bhav/features/admin/presentation/admin_units_cubit.dart'
    as _i783;
import 'package:mol_bhav/features/admin/presentation/admin_user_detail_cubit.dart'
    as _i453;
import 'package:mol_bhav/features/admin/presentation/admin_users_cubit.dart'
    as _i90;
import 'package:mol_bhav/features/admin/presentation/admin_version_cubit.dart'
    as _i696;
import 'package:mol_bhav/features/admin/presentation/pull_history_cubit.dart'
    as _i582;
import 'package:mol_bhav/features/admin/presentation/pull_job_cubit.dart'
    as _i383;
import 'package:mol_bhav/features/alerts/data/alerts_data.dart' as _i89;
import 'package:mol_bhav/features/alerts/domain/alerts.dart' as _i1045;
import 'package:mol_bhav/features/alerts/presentation/alert_rules_cubit.dart'
    as _i352;
import 'package:mol_bhav/features/alerts/presentation/alerts_cubits.dart'
    as _i644;
import 'package:mol_bhav/features/app_features/data/app_features_data.dart'
    as _i814;
import 'package:mol_bhav/features/app_features/domain/app_features.dart'
    as _i92;
import 'package:mol_bhav/features/app_features/presentation/feature_switches_cubit.dart'
    as _i238;
import 'package:mol_bhav/features/app_notice/data/app_notice_data.dart'
    as _i930;
import 'package:mol_bhav/features/app_notice/domain/app_notice.dart' as _i260;
import 'package:mol_bhav/features/app_notice/presentation/app_notice_cubit.dart'
    as _i513;
import 'package:mol_bhav/features/app_version/data/app_version_data.dart'
    as _i126;
import 'package:mol_bhav/features/app_version/domain/app_version.dart' as _i540;
import 'package:mol_bhav/features/app_version/presentation/app_version_cubit.dart'
    as _i990;
import 'package:mol_bhav/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i875;
import 'package:mol_bhav/features/auth/data/msg91_otp_widget.dart' as _i900;
import 'package:mol_bhav/features/auth/data/password_reset_data.dart' as _i757;
import 'package:mol_bhav/features/auth/data/repositories/auth_repository_impl.dart'
    as _i155;
import 'package:mol_bhav/features/auth/domain/entities/otp_challenge.dart'
    as _i769;
import 'package:mol_bhav/features/auth/domain/otp_widget.dart' as _i1065;
import 'package:mol_bhav/features/auth/domain/password_reset.dart' as _i955;
import 'package:mol_bhav/features/auth/domain/repositories/auth_repository.dart'
    as _i697;
import 'package:mol_bhav/features/auth/domain/usecases/password_auth.dart'
    as _i1050;
import 'package:mol_bhav/features/auth/domain/usecases/request_otp.dart'
    as _i971;
import 'package:mol_bhav/features/auth/domain/usecases/verify_otp.dart'
    as _i446;
import 'package:mol_bhav/features/auth/presentation/cubit/forgot_password_cubit.dart'
    as _i148;
import 'package:mol_bhav/features/auth/presentation/cubit/login_cubit.dart'
    as _i597;
import 'package:mol_bhav/features/auth/presentation/cubit/otp_cubit.dart'
    as _i245;
import 'package:mol_bhav/features/billing/data/billing_data.dart' as _i196;
import 'package:mol_bhav/features/billing/domain/billing.dart' as _i690;
import 'package:mol_bhav/features/billing/presentation/cubit/coupon_cubit.dart'
    as _i628;
import 'package:mol_bhav/features/billing/presentation/cubit/plans_cubit.dart'
    as _i435;
import 'package:mol_bhav/features/billing/presentation/cubit/subscription_cubit.dart'
    as _i61;
import 'package:mol_bhav/features/catalog/data/catalog_data.dart' as _i214;
import 'package:mol_bhav/features/catalog/domain/catalog.dart' as _i169;
import 'package:mol_bhav/features/home/presentation/home_cubit.dart' as _i197;
import 'package:mol_bhav/features/home/presentation/home_prefetcher.dart'
    as _i894;
import 'package:mol_bhav/features/home_banners/data/home_banners_data.dart'
    as _i341;
import 'package:mol_bhav/features/home_banners/domain/home_banners.dart'
    as _i983;
import 'package:mol_bhav/features/home_banners/presentation/home_banners_cubit.dart'
    as _i294;
import 'package:mol_bhav/features/markets/data/mandi_prices_data.dart' as _i216;
import 'package:mol_bhav/features/markets/data/markets_data.dart' as _i217;
import 'package:mol_bhav/features/markets/domain/mandi_prices.dart' as _i995;
import 'package:mol_bhav/features/markets/domain/markets_repository.dart'
    as _i806;
import 'package:mol_bhav/features/markets/presentation/mandi_prices_cubit.dart'
    as _i804;
import 'package:mol_bhav/features/markets/presentation/markets_cubits.dart'
    as _i333;
import 'package:mol_bhav/features/monetization/data/monetization_data.dart'
    as _i445;
import 'package:mol_bhav/features/monetization/domain/monetization.dart'
    as _i297;
import 'package:mol_bhav/features/monetization/presentation/ads/interstitial_ads.dart'
    as _i800;
import 'package:mol_bhav/features/monetization/presentation/unlock_cubit.dart'
    as _i1007;
import 'package:mol_bhav/features/notifications/data/notification_prefs_data.dart'
    as _i234;
import 'package:mol_bhav/features/notifications/domain/notification_prefs.dart'
    as _i287;
import 'package:mol_bhav/features/notifications/presentation/notification_prefs_cubit.dart'
    as _i103;
import 'package:mol_bhav/features/onboarding/data/datasources/onboarding_remote_data_source.dart'
    as _i298;
import 'package:mol_bhav/features/onboarding/data/repositories/onboarding_repository_impl.dart'
    as _i340;
import 'package:mol_bhav/features/onboarding/domain/repositories/onboarding_repository.dart'
    as _i417;
import 'package:mol_bhav/features/onboarding/domain/usecases/onboarding_usecases.dart'
    as _i178;
import 'package:mol_bhav/features/onboarding/presentation/cubit/business_profile_cubit.dart'
    as _i976;
import 'package:mol_bhav/features/onboarding/presentation/cubit/select_category_cubit.dart'
    as _i1020;
import 'package:mol_bhav/features/opportunities/data/opportunities_data.dart'
    as _i405;
import 'package:mol_bhav/features/opportunities/domain/opportunities.dart'
    as _i693;
import 'package:mol_bhav/features/price_status/data/price_data_status_data.dart'
    as _i631;
import 'package:mol_bhav/features/price_status/domain/price_data_status.dart'
    as _i25;
import 'package:mol_bhav/features/price_status/presentation/price_data_status_cubit.dart'
    as _i324;
import 'package:mol_bhav/features/promotions/data/promotion_events_tracker.dart'
    as _i956;
import 'package:mol_bhav/features/promotions/data/promotions_data.dart'
    as _i292;
import 'package:mol_bhav/features/promotions/domain/promotions.dart' as _i249;
import 'package:mol_bhav/features/suppliers/data/suppliers_data.dart' as _i271;
import 'package:mol_bhav/features/suppliers/domain/suppliers.dart' as _i154;
import 'package:mol_bhav/features/suppliers/presentation/suppliers_cubit.dart'
    as _i958;
import 'package:mol_bhav/features/support/data/support_data.dart' as _i551;
import 'package:mol_bhav/features/support/domain/support.dart' as _i339;
import 'package:mol_bhav/features/support/presentation/support_cubits.dart'
    as _i760;
import 'package:mol_bhav/features/tools/data/tools_data.dart' as _i844;
import 'package:mol_bhav/features/tools/domain/tools.dart' as _i17;
import 'package:mol_bhav/features/tools/presentation/tools_cubits.dart'
    as _i825;
import 'package:mol_bhav/features/watchlist/data/watchlist_data.dart' as _i587;
import 'package:mol_bhav/features/watchlist/domain/watchlist.dart' as _i887;
import 'package:mol_bhav/features/watchlist/presentation/watchlist_cubit.dart'
    as _i312;
import 'package:mol_bhav/features/watchlist/presentation/watchlist_picker.dart'
    as _i692;
import 'package:mol_bhav/features/weather/data/weather_remote_data_source.dart'
    as _i321;
import 'package:mol_bhav/features/weather/data/weather_repository_impl.dart'
    as _i735;
import 'package:mol_bhav/features/weather/domain/weather.dart' as _i524;
import 'package:mol_bhav/features/weather/presentation/weather_cubit.dart'
    as _i645;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    final weatherModule = _$WeatherModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.factory<_i1044.Countdown>(() => const _i1044.Countdown());
    gh.lazySingleton<_i992.MobileAdsBootstrap>(
      () => _i992.MobileAdsBootstrap(),
    );
    gh.lazySingleton<_i1046.GoogleIdTokenSource>(
      () => _i1046.GoogleIdTokenSource(),
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i923.RazorpayService>(() => _i923.RazorpayService());
    gh.lazySingleton<_i1065.OtpWidgetGateway>(
      () => _i900.Msg91OtpWidgetGateway(),
    );
    gh.lazySingleton<_i444.TokenRefresher>(() => _i444.DioTokenRefresher());
    gh.lazySingleton<_i1066.SavedCredentialsStore>(
      () => _i1066.SavedCredentialsStore(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i411.TokenStorage>(
      () => _i411.TokenStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i540.InstalledVersion>(
      () => _i126.PackageInfoInstalledVersion(),
    );
    gh.lazySingleton<_i550.TokenRenewal>(
      () => _i550.TokenRenewal(
        gh<_i411.TokenStorage>(),
        gh<_i444.TokenRefresher>(),
      ),
    );
    gh.lazySingleton<_i977.AdPersonalisationCubit>(
      () => _i977.AdPersonalisationCubit(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i1056.InterstitialPacer>(
      () => _i1056.InterstitialPacer(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i98.LocaleRepository>(
      () => _i98.LocaleRepository(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i351.LocationPermissionHandler>(
      () => _i351.LocationPermissionHandler(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i286.HomeWeatherAnimationCubit>(
      () => _i286.HomeWeatherAnimationCubit(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i756.ResponseCache>(
      () => _i756.ResponseCache(
        gh<_i460.SharedPreferences>(),
        gh<_i98.LocaleRepository>(),
      ),
    );
    gh.lazySingleton<_i243.LocaleCubit>(
      () => _i243.LocaleCubit(
        gh<_i98.LocaleRepository>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i969.AdRequestFactory>(
      () => _i969.AdRequestFactory(gh<_i977.AdPersonalisationCubit>()),
    );
    gh.lazySingleton<_i599.FirstRunPermissions>(
      () => _i599.FirstRunPermissions(
        gh<_i460.SharedPreferences>(),
        gh<_i351.LocationPermissionHandler>(),
      ),
    );
    gh.lazySingleton<_i115.SessionManager>(
      () => _i115.SessionManager(
        gh<_i411.TokenStorage>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i537.RewardedAdPlayer>(
      () => _i537.RewardedAdPlayer(
        gh<_i992.MobileAdsBootstrap>(),
        gh<_i969.AdRequestFactory>(),
      ),
    );
    gh.lazySingleton<_i743.AdminMode>(
      () => _i743.AdminMode(gh<_i115.SessionManager>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(
        gh<_i411.TokenStorage>(),
        gh<_i444.TokenRefresher>(),
        gh<_i115.SessionManager>(),
        gh<_i98.LocaleRepository>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i955.PasswordResetRepository>(
      () => _i757.PasswordResetRepositoryImpl(
        gh<_i361.Dio>(),
        gh<_i1065.OtpWidgetGateway>(),
      ),
    );
    gh.lazySingleton<_i89.AlertsRemoteDataSource>(
      () => _i89.DioAlertsRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i234.NotificationDeviceDataSource>(
      () => _i234.DioNotificationDeviceDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i995.MandiPricesRepository>(
      () => _i216.MandiPricesRepositoryImpl(
        gh<_i361.Dio>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i169.CatalogRepository>(
      () => _i214.CatalogRepositoryImpl(
        gh<_i361.Dio>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i826.AdminCampaignsRepository>(
      () => _i808.AdminCampaignsRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i73.AdminSupportRepository>(
      () => _i715.AdminSupportRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i25.PriceDataStatusRepository>(
      () => _i631.PriceDataStatusRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i217.MarketsRemoteDataSource>(
      () => _i217.DioMarketsRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i92.AppFeaturesRepository>(
      () => _i814.AppFeaturesRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i602.AdminDashboardRepository>(
      () => _i648.AdminDashboardRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i791.AdminMandisRepository>(
      () => _i576.AdminMandisRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i154.SuppliersRepository>(
      () => _i271.SuppliersRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i555.AdminBillingRepository>(
      () => _i1051.AdminBillingRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i875.AuthRemoteDataSource>(
      () => _i875.DioAuthRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i234.NotificationPrefsRemoteDataSource>(
      () => _i234.DioNotificationPrefsRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i297.MonetizationRepository>(
      () => _i445.MonetizationRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i798.AdminJobsRepository>(
      () => _i651.AdminJobsRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i195.AdminCommoditiesRepository>(
      () => _i447.AdminCommoditiesRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.factory<_i995.GetMandiPrices>(
      () => _i995.GetMandiPrices(gh<_i995.MandiPricesRepository>()),
    );
    gh.lazySingleton<_i983.HomeBannersRepository>(
      () => _i341.HomeBannersRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i405.OpportunitiesRemoteDataSource>(
      () => _i405.DioOpportunitiesRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i287.NotificationPrefsRepository>(
      () => _i234.NotificationPrefsRepositoryImpl(
        gh<_i234.NotificationPrefsRemoteDataSource>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i196.BillingRemoteDataSource>(
      () => _i196.DioBillingRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i260.AppNoticeRepository>(
      () => _i930.AppNoticeRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i540.AppVersionRepository>(
      () => _i126.AppVersionRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i908.AdminAdsRepository>(
      () => _i580.AdminAdsRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i321.WeatherRemoteDataSource>(
      () => weatherModule.weatherRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i590.AdminStatesRepository>(
      () => _i909.AdminStatesRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i17.ReportsRepository>(
      () => _i844.ReportsRepositoryImpl(
        gh<_i361.Dio>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i249.PromotionsRepository>(
      () => _i292.PromotionsRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i919.AdminIngestionRepository>(
      () => _i688.AdminIngestionRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i968.AccountRemoteDataSource>(
      () => _i968.DioAccountRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i322.AdminUsersRepository>(
      () => _i799.AdminUsersRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i704.AdminAuditRepository>(
      () => _i740.AdminAuditRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i587.WatchlistRemoteDataSource>(
      () => _i587.DioWatchlistRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i570.AdminSubscriptionsRepository>(
      () => _i627.AdminSubscriptionsRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i298.OnboardingRemoteDataSource>(
      () => _i298.DioOnboardingRemoteDataSource(
        gh<_i361.Dio>(),
        gh<_i460.SharedPreferences>(),
        gh<_i98.LocaleRepository>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i530.AdminMarketsRepository>(
      () => _i414.AdminMarketsRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i780.AdminProductsRepository>(
      () => _i215.AdminProductsRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i339.SupportRepository>(
      () => _i551.SupportRepositoryImpl(
        gh<_i361.Dio>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i629.AdminCategoriesRepository>(
      () => _i482.AdminCategoriesRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.factory<_i148.ForgotPasswordCubit>(
      () => _i148.ForgotPasswordCubit(gh<_i955.PasswordResetRepository>()),
    );
    gh.factory<_i179.AdminCouponsCubit>(
      () => _i179.AdminCouponsCubit(gh<_i555.AdminBillingRepository>()),
    );
    gh.factory<_i557.AdminPlansCubit>(
      () => _i557.AdminPlansCubit(gh<_i555.AdminBillingRepository>()),
    );
    gh.lazySingleton<_i693.OpportunitiesRepository>(
      () => _i405.OpportunitiesRepositoryImpl(
        gh<_i405.OpportunitiesRemoteDataSource>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i990.AppVersionCubit>(
      () => _i990.AppVersionCubit(
        gh<_i540.AppVersionRepository>(),
        gh<_i540.InstalledVersion>(),
      ),
    );
    gh.lazySingleton<_i536.AdminSuppliersRepository>(
      () => _i367.AdminSuppliersRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i17.EstimatorRepository>(
      () => _i844.EstimatorRepositoryImpl(
        gh<_i361.Dio>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i283.AdminUnitsRepository>(
      () => _i578.AdminUnitsRepositoryImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i690.BillingRepository>(
      () => _i196.BillingRepositoryImpl(
        gh<_i196.BillingRemoteDataSource>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.factory<_i886.AdminTicketThreadCubit>(
      () => _i886.AdminTicketThreadCubit(gh<_i73.AdminSupportRepository>()),
    );
    gh.factory<_i253.AdminTicketsCubit>(
      () => _i253.AdminTicketsCubit(gh<_i73.AdminSupportRepository>()),
    );
    gh.lazySingleton<_i294.HomeBannersCubit>(
      () => _i294.HomeBannersCubit(gh<_i983.HomeBannersRepository>()),
    );
    gh.factory<_i230.AdminBannersCubit>(
      () => _i230.AdminBannersCubit(
        gh<_i983.HomeBannersRepository>(),
        gh<_i294.HomeBannersCubit>(),
      ),
    );
    gh.lazySingleton<_i552.NotificationService>(
      () => _i552.NotificationService(gh<_i234.NotificationDeviceDataSource>()),
    );
    gh.factory<_i538.AdminStatesCubit>(
      () => _i538.AdminStatesCubit(gh<_i590.AdminStatesRepository>()),
    );
    gh.factory<_i804.MandiPricesCubit>(
      () => _i804.MandiPricesCubit(
        gh<_i995.GetMandiPrices>(),
        gh<_i736.ProfileCubit>(),
      ),
    );
    gh.factory<_i83.AdminDashboardCubit>(
      () => _i83.AdminDashboardCubit(gh<_i602.AdminDashboardRepository>()),
    );
    gh.factory<_i1072.AdminAdsCubit>(
      () => _i1072.AdminAdsCubit(gh<_i908.AdminAdsRepository>()),
    );
    gh.factory<_i237.AdminCampaignCubit>(
      () => _i237.AdminCampaignCubit(gh<_i908.AdminAdsRepository>()),
    );
    gh.factory<_i582.PullHistoryCubit>(
      () => _i582.PullHistoryCubit(gh<_i798.AdminJobsRepository>()),
    );
    gh.factory<_i383.PullJobCubit>(
      () => _i383.PullJobCubit(gh<_i798.AdminJobsRepository>()),
    );
    gh.factory<_i88.AdminMandisCubit>(
      () => _i88.AdminMandisCubit(gh<_i791.AdminMandisRepository>()),
    );
    gh.factory<_i479.AdminProductsCubit>(
      () => _i479.AdminProductsCubit(
        gh<_i780.AdminProductsRepository>(),
        gh<_i195.AdminCommoditiesRepository>(),
      ),
    );
    gh.lazySingleton<_i238.FeatureSwitchesCubit>(
      () => _i238.FeatureSwitchesCubit(gh<_i92.AppFeaturesRepository>()),
    );
    gh.lazySingleton<_i1045.AlertsRepository>(
      () => _i89.AlertsRepositoryImpl(
        gh<_i89.AlertsRemoteDataSource>(),
        gh<_i169.CatalogRepository>(),
        gh<_i756.ResponseCache>(),
        gh<_i405.OpportunitiesRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i324.PriceDataStatusCubit>(
      () => _i324.PriceDataStatusCubit(gh<_i25.PriceDataStatusRepository>()),
    );
    gh.factory<_i32.AdminCampaignListCubit>(
      () => _i32.AdminCampaignListCubit(gh<_i826.AdminCampaignsRepository>()),
    );
    gh.factory<_i1045.GetAlerts>(
      () => _i1045.GetAlerts(gh<_i1045.AlertsRepository>()),
    );
    gh.factory<_i1045.GetAlertOptions>(
      () => _i1045.GetAlertOptions(gh<_i1045.AlertsRepository>()),
    );
    gh.factory<_i1045.GetAlertMarkets>(
      () => _i1045.GetAlertMarkets(gh<_i1045.AlertsRepository>()),
    );
    gh.factory<_i1045.GetCurrentPrice>(
      () => _i1045.GetCurrentPrice(gh<_i1045.AlertsRepository>()),
    );
    gh.factory<_i1045.CreateAlert>(
      () => _i1045.CreateAlert(gh<_i1045.AlertsRepository>()),
    );
    gh.factory<_i352.AlertRulesCubit>(
      () => _i352.AlertRulesCubit(gh<_i1045.AlertsRepository>()),
    );
    gh.factory<_i958.SuppliersCubit>(
      () => _i958.SuppliersCubit(gh<_i154.SuppliersRepository>()),
    );
    gh.lazySingleton<_i417.OnboardingRepository>(
      () => _i340.OnboardingRepositoryImpl(
        gh<_i298.OnboardingRemoteDataSource>(),
        gh<_i115.SessionManager>(),
      ),
    );
    gh.factory<_i1012.AdminFeaturesCubit>(
      () => _i1012.AdminFeaturesCubit(
        gh<_i92.AppFeaturesRepository>(),
        gh<_i238.FeatureSwitchesCubit>(),
      ),
    );
    gh.factory<_i453.AdminUserDetailCubit>(
      () => _i453.AdminUserDetailCubit(gh<_i322.AdminUsersRepository>()),
    );
    gh.factory<_i90.AdminUsersCubit>(
      () => _i90.AdminUsersCubit(gh<_i322.AdminUsersRepository>()),
    );
    gh.factory<_i430.AdminCategoriesCubit>(
      () => _i430.AdminCategoriesCubit(gh<_i629.AdminCategoriesRepository>()),
    );
    gh.factory<_i103.NotificationPrefsCubit>(
      () => _i103.NotificationPrefsCubit(
        gh<_i287.NotificationPrefsRepository>(),
        gh<_i552.NotificationService>(),
      ),
    );
    gh.lazySingleton<_i956.PromotionEventsTracker>(
      () => _i956.PromotionEventsTracker(
        gh<_i249.PromotionsRepository>(),
        gh<_i115.SessionManager>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i783.AdminUnitsCubit>(
      () => _i783.AdminUnitsCubit(gh<_i283.AdminUnitsRepository>()),
    );
    gh.factory<_i297.GetEntitlements>(
      () => _i297.GetEntitlements(gh<_i297.MonetizationRepository>()),
    );
    gh.factory<_i297.StartAdUnlock>(
      () => _i297.StartAdUnlock(gh<_i297.MonetizationRepository>()),
    );
    gh.factory<_i297.GetAdUnlockSession>(
      () => _i297.GetAdUnlockSession(gh<_i297.MonetizationRepository>()),
    );
    gh.factory<_i297.CompleteUnlockWithoutAds>(
      () => _i297.CompleteUnlockWithoutAds(gh<_i297.MonetizationRepository>()),
    );
    gh.factory<_i696.AdminVersionCubit>(
      () => _i696.AdminVersionCubit(
        gh<_i540.AppVersionRepository>(),
        gh<_i990.AppVersionCubit>(),
      ),
    );
    gh.factory<_i1019.AdminAuditCubit>(
      () => _i1019.AdminAuditCubit(gh<_i704.AdminAuditRepository>()),
    );
    gh.lazySingleton<_i695.AccountRepository>(
      () => _i968.AccountRepositoryImpl(
        gh<_i968.AccountRemoteDataSource>(),
        gh<_i115.SessionManager>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i524.WeatherRepository>(
      () => _i735.WeatherRepositoryImpl(
        gh<_i321.WeatherRemoteDataSource>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.lazySingleton<_i697.AuthRepository>(
      () => _i155.AuthRepositoryImpl(
        gh<_i875.AuthRemoteDataSource>(),
        gh<_i115.SessionManager>(),
        gh<_i1065.OtpWidgetGateway>(),
      ),
    );
    gh.factory<_i313.AdminMarketsCubit>(
      () => _i313.AdminMarketsCubit(
        gh<_i919.AdminIngestionRepository>(),
        gh<_i530.AdminMarketsRepository>(),
      ),
    );
    gh.factory<_i628.CouponCubit>(
      () => _i628.CouponCubit(gh<_i690.BillingRepository>()),
    );
    gh.factory<_i435.PlansCubit>(
      () => _i435.PlansCubit(gh<_i690.BillingRepository>()),
    );
    gh.factory<_i759.AdminCommoditiesCubit>(
      () => _i759.AdminCommoditiesCubit(
        gh<_i919.AdminIngestionRepository>(),
        gh<_i195.AdminCommoditiesRepository>(),
      ),
    );
    gh.factory<_i737.AdminCampaignFormCubit>(
      () => _i737.AdminCampaignFormCubit(
        gh<_i826.AdminCampaignsRepository>(),
        gh<_i919.AdminIngestionRepository>(),
      ),
    );
    gh.factory<_i970.AdminSubscriptionsCubit>(
      () => _i970.AdminSubscriptionsCubit(
        gh<_i570.AdminSubscriptionsRepository>(),
      ),
    );
    gh.lazySingleton<_i887.WatchlistRepository>(
      () => _i587.WatchlistRepositoryImpl(
        gh<_i587.WatchlistRemoteDataSource>(),
        gh<_i756.ResponseCache>(),
      ),
    );
    gh.factory<_i249.GetPromotion>(
      () => _i249.GetPromotion(gh<_i249.PromotionsRepository>()),
    );
    gh.lazySingleton<_i806.MarketsRepository>(
      () => _i217.MarketsRepositoryImpl(
        gh<_i217.MarketsRemoteDataSource>(),
        gh<_i756.ResponseCache>(),
        gh<_i693.OpportunitiesRepository>(),
      ),
    );
    gh.factory<_i887.WatchWatchlist>(
      () => _i887.WatchWatchlist(gh<_i887.WatchlistRepository>()),
    );
    gh.factory<_i887.AddToWatchlist>(
      () => _i887.AddToWatchlist(gh<_i887.WatchlistRepository>()),
    );
    gh.factory<_i887.RemoveFromWatchlist>(
      () => _i887.RemoveFromWatchlist(gh<_i887.WatchlistRepository>()),
    );
    gh.lazySingleton<_i513.AppNoticeCubit>(
      () => _i513.AppNoticeCubit(gh<_i260.AppNoticeRepository>()),
    );
    gh.factory<_i178.GetProfileOptions>(
      () => _i178.GetProfileOptions(gh<_i417.OnboardingRepository>()),
    );
    gh.factory<_i178.GetDistricts>(
      () => _i178.GetDistricts(gh<_i417.OnboardingRepository>()),
    );
    gh.factory<_i178.SaveBusinessProfile>(
      () => _i178.SaveBusinessProfile(gh<_i417.OnboardingRepository>()),
    );
    gh.factory<_i178.GetCategories>(
      () => _i178.GetCategories(gh<_i417.OnboardingRepository>()),
    );
    gh.factory<_i178.GetSavedProfile>(
      () => _i178.GetSavedProfile(gh<_i417.OnboardingRepository>()),
    );
    gh.factory<_i178.SaveCategories>(
      () => _i178.SaveCategories(gh<_i417.OnboardingRepository>()),
    );
    gh.factory<_i695.WatchAccountProfile>(
      () => _i695.WatchAccountProfile(gh<_i695.AccountRepository>()),
    );
    gh.factory<_i695.InvalidateAccountProfile>(
      () => _i695.InvalidateAccountProfile(gh<_i695.AccountRepository>()),
    );
    gh.factory<_i695.UpdateNotifications>(
      () => _i695.UpdateNotifications(gh<_i695.AccountRepository>()),
    );
    gh.factory<_i695.UpdatePreferredLanguage>(
      () => _i695.UpdatePreferredLanguage(gh<_i695.AccountRepository>()),
    );
    gh.factory<_i695.SignOut>(
      () => _i695.SignOut(gh<_i695.AccountRepository>()),
    );
    gh.factory<_i105.AdminSuppliersCubit>(
      () => _i105.AdminSuppliersCubit(
        gh<_i536.AdminSuppliersRepository>(),
        gh<_i791.AdminMandisRepository>(),
      ),
    );
    gh.factory<_i339.GetSupportFaq>(
      () => _i339.GetSupportFaq(gh<_i339.SupportRepository>()),
    );
    gh.factory<_i339.GetSupportContact>(
      () => _i339.GetSupportContact(gh<_i339.SupportRepository>()),
    );
    gh.factory<_i339.GetSupportTickets>(
      () => _i339.GetSupportTickets(gh<_i339.SupportRepository>()),
    );
    gh.factory<_i339.GetSupportTicket>(
      () => _i339.GetSupportTicket(gh<_i339.SupportRepository>()),
    );
    gh.factory<_i339.CreateSupportTicket>(
      () => _i339.CreateSupportTicket(gh<_i339.SupportRepository>()),
    );
    gh.factory<_i339.ReplyToSupportTicket>(
      () => _i339.ReplyToSupportTicket(gh<_i339.SupportRepository>()),
    );
    gh.factory<_i239.AdminNoticeCubit>(
      () => _i239.AdminNoticeCubit(
        gh<_i260.AppNoticeRepository>(),
        gh<_i513.AppNoticeCubit>(),
      ),
    );
    gh.factory<_i760.MyTicketsCubit>(
      () => _i760.MyTicketsCubit(gh<_i339.GetSupportTickets>()),
    );
    gh.factory<_i644.AlertsCubit>(
      () => _i644.AlertsCubit(gh<_i1045.GetAlerts>(), gh<_i736.ProfileCubit>()),
    );
    gh.lazySingleton<_i894.HomePrefetcher>(
      () => _i894.HomePrefetcher(gh<_i1045.AlertsRepository>()),
    );
    gh.factory<_i1020.SelectCategoryCubit>(
      () => _i1020.SelectCategoryCubit(
        gh<_i178.GetCategories>(),
        gh<_i178.SaveCategories>(),
        gh<_i178.GetSavedProfile>(),
      ),
    );
    gh.factory<_i976.BusinessProfileCubit>(
      () => _i976.BusinessProfileCubit(
        gh<_i178.GetProfileOptions>(),
        gh<_i178.GetDistricts>(),
        gh<_i178.SaveBusinessProfile>(),
        gh<_i178.GetSavedProfile>(),
        gh<_i98.LocaleRepository>(),
      ),
    );
    gh.lazySingleton<_i736.ProfileCubit>(
      () => _i736.ProfileCubit(
        gh<_i695.WatchAccountProfile>(),
        gh<_i695.InvalidateAccountProfile>(),
        gh<_i115.SessionManager>(),
        gh<_i243.LocaleCubit>(),
      ),
    );
    gh.factory<_i1007.UnlockCubit>(
      () => _i1007.UnlockCubit(
        gh<_i297.GetEntitlements>(),
        gh<_i297.StartAdUnlock>(),
        gh<_i297.GetAdUnlockSession>(),
        gh<_i297.CompleteUnlockWithoutAds>(),
        gh<_i537.RewardedAdPlayer>(),
        gh<_i736.ProfileCubit>(),
      ),
    );
    gh.factory<_i760.HelpSupportCubit>(
      () => _i760.HelpSupportCubit(
        gh<_i339.GetSupportFaq>(),
        gh<_i339.GetSupportContact>(),
      ),
    );
    gh.lazySingleton<_i645.WeatherCubit>(
      () => _i645.WeatherCubit(
        gh<_i524.WeatherRepository>(),
        gh<_i351.LocationPermissionHandler>(),
      ),
    );
    gh.factory<_i760.TicketThreadCubit>(
      () => _i760.TicketThreadCubit(
        gh<_i339.GetSupportTicket>(),
        gh<_i339.ReplyToSupportTicket>(),
      ),
    );
    gh.lazySingleton<_i800.InterstitialAds>(
      () => _i800.InterstitialAds(
        gh<_i992.MobileAdsBootstrap>(),
        gh<_i969.AdRequestFactory>(),
        gh<_i1056.InterstitialPacer>(),
        gh<_i736.ProfileCubit>(),
      ),
    );
    gh.factory<_i957.MoreCubit>(
      () => _i957.MoreCubit(
        gh<_i736.ProfileCubit>(),
        gh<_i695.SignOut>(),
        gh<_i552.NotificationService>(),
        gh<_i243.LocaleCubit>(),
        gh<_i695.UpdatePreferredLanguage>(),
      ),
    );
    gh.factory<_i806.GetCommodities>(
      () => _i806.GetCommodities(gh<_i806.MarketsRepository>()),
    );
    gh.factory<_i806.GetMarketComparison>(
      () => _i806.GetMarketComparison(gh<_i806.MarketsRepository>()),
    );
    gh.factory<_i806.GetPriceTrend>(
      () => _i806.GetPriceTrend(gh<_i806.MarketsRepository>()),
    );
    gh.factory<_i806.GetBuyingOpportunity>(
      () => _i806.GetBuyingOpportunity(gh<_i806.MarketsRepository>()),
    );
    gh.factory<_i333.BuyingOpportunityCubit>(
      () => _i333.BuyingOpportunityCubit(gh<_i806.GetBuyingOpportunity>()),
    );
    gh.factory<_i1050.GetLoginMethods>(
      () => _i1050.GetLoginMethods(gh<_i697.AuthRepository>()),
    );
    gh.factory<_i1050.LoginWithPassword>(
      () => _i1050.LoginWithPassword(gh<_i697.AuthRepository>()),
    );
    gh.factory<_i1050.RegisterWithPassword>(
      () => _i1050.RegisterWithPassword(gh<_i697.AuthRepository>()),
    );
    gh.factory<_i1050.LoginWithGoogle>(
      () => _i1050.LoginWithGoogle(gh<_i697.AuthRepository>()),
    );
    gh.factory<_i971.RequestOtp>(
      () => _i971.RequestOtp(gh<_i697.AuthRepository>()),
    );
    gh.factory<_i446.VerifyOtp>(
      () => _i446.VerifyOtp(gh<_i697.AuthRepository>()),
    );
    gh.factory<_i760.RaiseTicketCubit>(
      () => _i760.RaiseTicketCubit(gh<_i339.CreateSupportTicket>()),
    );
    gh.factoryParam<_i245.OtpCubit, _i769.OtpChallenge, dynamic>(
      (challenge, _) => _i245.OtpCubit(
        challenge,
        gh<_i446.VerifyOtp>(),
        gh<_i971.RequestOtp>(),
        gh<_i1044.Countdown>(),
      ),
    );
    gh.factory<_i61.SubscriptionCubit>(
      () => _i61.SubscriptionCubit(
        gh<_i690.BillingRepository>(),
        gh<_i736.ProfileCubit>(),
        gh<_i550.TokenRenewal>(),
      ),
    );
    gh.factory<_i825.ReportsCubit>(
      () => _i825.ReportsCubit(
        gh<_i17.ReportsRepository>(),
        gh<_i169.CatalogRepository>(),
        gh<_i995.MandiPricesRepository>(),
        gh<_i736.ProfileCubit>(),
        gh<_i98.LocaleRepository>(),
      ),
    );
    gh.lazySingleton<_i312.WatchlistCubit>(
      () => _i312.WatchlistCubit(
        gh<_i887.WatchWatchlist>(),
        gh<_i887.AddToWatchlist>(),
        gh<_i887.RemoveFromWatchlist>(),
        gh<_i115.SessionManager>(),
      ),
    );
    gh.factory<_i333.PriceTrendsCubit>(
      () => _i333.PriceTrendsCubit(gh<_i806.GetPriceTrend>()),
    );
    gh.factory<_i692.WatchlistPickerCubit>(
      () => _i692.WatchlistPickerCubit(
        gh<_i169.CatalogRepository>(),
        gh<_i736.ProfileCubit>(),
      ),
    );
    gh.factory<_i85.ChangePasswordCubit>(
      () => _i85.ChangePasswordCubit(
        gh<_i695.AccountRepository>(),
        gh<_i736.ProfileCubit>(),
        gh<_i552.NotificationService>(),
      ),
    );
    gh.factory<_i519.DeleteAccountCubit>(
      () => _i519.DeleteAccountCubit(
        gh<_i695.AccountRepository>(),
        gh<_i736.ProfileCubit>(),
        gh<_i552.NotificationService>(),
      ),
    );
    gh.factory<_i333.MarketComparisonCubit>(
      () => _i333.MarketComparisonCubit(
        gh<_i806.GetCommodities>(),
        gh<_i806.GetMarketComparison>(),
        gh<_i169.CatalogRepository>(),
        gh<_i736.ProfileCubit>(),
        gh<_i995.GetMandiPrices>(),
        gh<_i312.WatchlistCubit>(),
      ),
    );
    gh.factory<_i825.CostEstimatorCubit>(
      () => _i825.CostEstimatorCubit(
        gh<_i17.EstimatorRepository>(),
        gh<_i169.CatalogRepository>(),
        gh<_i995.MandiPricesRepository>(),
        gh<_i736.ProfileCubit>(),
      ),
    );
    gh.factory<_i644.CreateAlertCubit>(
      () => _i644.CreateAlertCubit(
        gh<_i1045.GetAlertOptions>(),
        gh<_i1045.GetAlertMarkets>(),
        gh<_i1045.GetCurrentPrice>(),
        gh<_i1045.CreateAlert>(),
        gh<_i736.ProfileCubit>(),
      ),
    );
    gh.factory<_i197.HomeCubit>(
      () => _i197.HomeCubit(
        gh<_i736.ProfileCubit>(),
        gh<_i312.WatchlistCubit>(),
        gh<_i169.CatalogRepository>(),
        gh<_i693.OpportunitiesRepository>(),
        gh<_i243.LocaleCubit>(),
        gh<_i894.HomePrefetcher>(),
      ),
    );
    gh.factory<_i597.LoginCubit>(
      () => _i597.LoginCubit(gh<_i971.RequestOtp>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i678.RegisterModule {}

class _$WeatherModule extends _i321.WeatherModule {}
