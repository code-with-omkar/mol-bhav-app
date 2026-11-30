import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/api_call.dart';
import '../../../../core/session/session_manager.dart';
import '../../domain/auth_failures.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/login_methods.dart';
import '../../domain/entities/mobile_number.dart';
import '../../domain/entities/otp_challenge.dart';
import '../../domain/otp_widget.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/auth_models.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote, this._session, this._otpWidget);

  final AuthRemoteDataSource _remote;
  final SessionManager _session;
  final OtpWidgetGateway _otpWidget;

  /// From `/auth/methods`: set when codes go through the provider's widget.
  OtpWidgetConfig? _widget;

  /// The widget's request for the number being verified.
  ({String mobile, String id})? _request;

  @override
  Future<Result<LoginMethods>> getLoginMethods() {
    return runApiCall(() async {
      final response = await _remote.getLoginMethods();
      final id = response.otpWidgetId;
      final token = response.otpWidgetToken;
      _widget = id == null || token == null
          ? null
          : OtpWidgetConfig(widgetId: id, token: token);
      return LoginMethods(
        otp: response.otp,
        password: response.password,
        google: response.google,
        googleClientId: response.googleClientId,
        passwordReset: response.passwordReset,
      );
    });
  }

  @override
  Future<Result<AuthSession>> loginWithPassword({
    required MobileNumber mobile,
    required String password,
  }) {
    return runApiCall(
      () async =>
          _startSession(await _remote.loginWithPassword(mobile.e164, password)),
      mapError: (e) => switch (e.response?.statusCode) {
        400 => const InvalidCredentialsFailure(),
        _ => null,
      },
    );
  }

  @override
  Future<Result<AuthSession>> registerWithPassword({
    required MobileNumber mobile,
    required String password,
  }) {
    return runApiCall(
      () async => _startSession(
        await _remote.registerWithPassword(mobile.e164, password),
      ),
      mapError: (e) => switch (e.response?.statusCode) {
        409 => const AccountExistsFailure(),
        _ => null,
      },
    );
  }

  @override
  Future<Result<AuthSession>> loginWithGoogle({
    required String idToken,
    MobileNumber? mobile,
  }) {
    return runApiCall(
      () async =>
          _startSession(await _remote.loginWithGoogle(idToken, mobile?.e164)),
      mapError: (e) => switch ((e.response?.statusCode, _errorCode(e))) {
        (422, 'Auth.PhoneRequired') => const GooglePhoneRequiredFailure(),
        (409, _) => const AccountExistsFailure(),
        (400, 'Auth.GoogleTokenInvalid') => const GoogleTokenInvalidFailure(),
        _ => null,
      },
    );
  }

  @override
  Future<Result<String?>> linkGoogle(String idToken) => runApiCall(
    () => _remote.linkGoogle(idToken),
    mapError: (e) => switch ((e.response?.statusCode, _errorCode(e))) {
      (409, _) => const GoogleLinkedElsewhereFailure(),
      (400, 'Auth.GoogleTokenInvalid') => const GoogleTokenInvalidFailure(),
      _ => null,
    },
  );

  @override
  Future<Result<void>> unlinkGoogle() => runApiCall(
    _remote.unlinkGoogle,
    mapError: (e) => switch (e.response?.statusCode) {
      422 => const LastSignInMethodFailure(),
      _ => null,
    },
  );

  static String? _errorCode(DioException e) => errorCode(e.response?.data);

  Future<AuthSession> _startSession(OtpVerifyResponse response) async {
    await _session.signIn(
      accessToken: response.accessToken,
      refreshToken: response.refreshToken,
      onboarded: response.isOnboarded,
    );
    return AuthSession(isOnboarded: response.isOnboarded);
  }

  @override
  Future<Result<OtpChallenge>> requestOtp(MobileNumber mobile) {
    final widget = _widget;
    if (widget != null) return _requestWidgetOtp(widget, mobile);
    return runApiCall(() async {
      final response = await _remote.requestOtp(mobile.e164);
      return OtpChallenge(
        mobile: mobile,
        codeLength: 6,
        resendAfter: Duration(seconds: response.resendCooldownSeconds),
      );
    });
  }

  /// The wait before "Resend" when the provider sends the codes.
  static const _widgetResendAfter = Duration(seconds: 30);

  Future<Result<OtpChallenge>> _requestWidgetOtp(
    OtpWidgetConfig widget,
    MobileNumber mobile,
  ) async {
    try {
      return await runApiCall(() async {
        final identifier = mobile.e164.replaceFirst('+', '');
        final earlier = _request;
        if (earlier != null && earlier.mobile == identifier) {
          try {
            await _otpWidget.resend(widget, earlier.id);
          } on OtpWidgetException {
            // The earlier request can no longer be resent: start a new one.
            _request = (
              mobile: identifier,
              id: await _otpWidget.send(widget, identifier),
            );
          }
        } else {
          _request = (
            mobile: identifier,
            id: await _otpWidget.send(widget, identifier),
          );
        }
        return OtpChallenge(
          mobile: mobile,
          codeLength: 6,
          resendAfter: _widgetResendAfter,
        );
      });
    } on OtpWidgetException catch (e) {
      return Err(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Result<AuthSession>> verifyOtp({
    required MobileNumber mobile,
    required String code,
  }) async {
    final widget = _widget;
    final request = _request;
    try {
      return await runApiCall(
        () async {
          if (widget == null) {
            return _startSession(await _remote.verifyOtp(mobile.e164, code));
          }
          if (request == null) throw const OtpWidgetException();
          final token = await _otpWidget.verify(widget, request.id, code);
          final session = await _startSession(
            await _remote.verifyOtpWidget(mobile.e164, token),
          );
          _request = null;
          return session;
        },
        mapError: (e) => switch (e.response?.statusCode) {
          400 || 401 || 422 => const InvalidOtpFailure(),
          _ => null,
        },
      );
    } on OtpWidgetException {
      return const Err(InvalidOtpFailure());
    }
  }
}
