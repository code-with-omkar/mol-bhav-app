import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../core/cache/cached_api_call.dart';
import '../../../core/cache/response_cache.dart';
import '../../../core/error/result.dart';
import '../../../core/network/api_call.dart';
import '../../../core/network/json.dart';
import '../../../core/session/session_manager.dart';
import '../domain/account.dart';

/// Account endpoints:
///
/// - `GET /profile` → `UserProfileResponse`
/// - `PUT /profile` → full replacement (notifications are part of the same endpoint)
abstract interface class AccountRemoteDataSource {
  Future<Map<String, dynamic>> getProfile();

  Future<void> updateProfile(Map<String, dynamic> body);

  Future<void> updateNotifications(Map<String, dynamic> body);

  Future<void> changePassword(Map<String, dynamic> body);

  Future<void> deleteAccount(Map<String, dynamic> body);
}

@LazySingleton(as: AccountRemoteDataSource)
class DioAccountRemoteDataSource implements AccountRemoteDataSource {
  DioAccountRemoteDataSource(this._dio);

  final Dio _dio;

  @override
  Future<Map<String, dynamic>> getProfile() async =>
      (await _dio.get<Map<String, dynamic>>('/profile')).data!;

  @override
  Future<void> updateProfile(Map<String, dynamic> body) =>
      _dio.put<void>('/profile', data: body);

  @override
  Future<void> updateNotifications(Map<String, dynamic> body) async {
    // Notification preferences are not yet a separate API endpoint.
    // No-op until a dedicated endpoint is added.
  }

  @override
  Future<void> changePassword(Map<String, dynamic> body) =>
      _dio.post<void>('/auth/password/change', data: body);

  @override
  Future<void> deleteAccount(Map<String, dynamic> body) =>
      _dio.post<void>('/auth/account/delete', data: body);
}

@LazySingleton(as: AccountRepository)
class AccountRepositoryImpl implements AccountRepository {
  AccountRepositoryImpl(this._remote, this._session, this._cache);

  /// Cache key of `GET /profile`; Home builds on the same profile.
  static const profileKey = 'profile';
  static const homeKey = 'home';

  final AccountRemoteDataSource _remote;
  final SessionManager _session;
  final ResponseCache _cache;

  @override
  Stream<Result<AccountProfile>> watchProfile() => watchCachedApiCall(
    cache: _cache,
    key: profileKey,
    fetch: _remote.getProfile,
    parse: (json) => _profile(json as Map<String, dynamic>),
  );

  @override
  Future<void> invalidateProfile() =>
      _cache.invalidate(const [profileKey, homeKey]);

  static AccountProfile _profile(Map<String, dynamic> j) {
    return AccountProfile(
      name: j.strOrNull('displayName') ?? '',
      phoneNumberMasked: j.strOrNull('phoneNumberMasked') ?? '',
      userId: j.strOrNull('userId') ?? '',
      businessTypeName: j.strOrNull('businessType') ?? '',
      districtName:
          j.strOrNull('districtName') ?? j.strOrNull('district') ?? '',
      stateName: j.strOrNull('stateName') ?? j.strOrNull('state') ?? '',
      stateId: j.strOrNull('stateId'),
      districtId: j.strOrNull('districtId'),
      preferredLanguage: j.strOrNull('preferredLanguage'),
      categoryCodes: j.strings('categories'),
      categoryNames: [
        for (final c in (j['categoryDetails'] as List<dynamic>? ?? const []))
          (c as Map<String, dynamic>).str('name'),
      ],
      isPro: j.str('subscriptionTier') == 'pro',
      pushEnabled: j.flag('pushEnabled'),
      whatsappEnabled: j.flag('whatsAppEnabled'),
      isAdmin: j.flag('isAdmin'),
      // Older cached bodies lack these: assume a password, nothing linked.
      hasPassword: j['hasPassword'] as bool? ?? true,
      hasGoogleLogin: j.flag('hasGoogleLogin'),
      googleEmail: j.strOrNull('googleEmail'),
    );
  }

  @override
  Future<Result<void>> updateNotifications({
    required bool push,
    required bool whatsapp,
  }) => runApiCall(
    () => _remote.updateNotifications({'push': push, 'whatsapp': whatsapp}),
  );

  @override
  Future<Result<void>> updateLanguage(String code) => runApiCall(() async {
    // PUT /profile is a full replacement: send back what is saved, in the
    // keys the server accepts (district is the English name).
    final j = await _remote.getProfile();
    await _remote.updateProfile({
      'displayName': j.strOrNull('displayName'),
      'businessType':
          j.strOrNull('businessTypeCode') ?? j.strOrNull('businessType'),
      'state': j.strOrNull('stateCode') ?? j.strOrNull('state'),
      'district': j.strOrNull('district') ?? j.strOrNull('districtName'),
      'preferredLanguage': code,
      'categories': j.strings('categories'),
    });
    await invalidateProfile();
  });

  @override
  Future<Result<void>> changePassword({
    String? currentPassword,
    required String newPassword,
  }) => runApiCall(
    () => _remote.changePassword({
      'currentPassword': ?currentPassword,
      'newPassword': newPassword,
    }),
  );

  @override
  Future<Result<void>> deleteAccount({String? password}) =>
      runApiCall(() => _remote.deleteAccount({'password': ?password}));

  @override
  Future<void> signOut() => _session.signOut();
}
