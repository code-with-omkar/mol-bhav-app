import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../../../core/network/api_call.dart';
import '../../../core/network/interceptors.dart';
import '../domain/auth_failures.dart';
import '../domain/otp_widget.dart';
import '../domain/password_reset.dart';

/// "Forgot password", without a session. When the API names an OTP widget the
/// code goes by the provider's SMS and the API gets the provider's token;
/// otherwise the API sends and checks the code itself.
@LazySingleton(as: PasswordResetRepository)
class PasswordResetRepositoryImpl implements PasswordResetRepository {
  PasswordResetRepositoryImpl(this._dio, this._otpWidget);

  final Dio _dio;
  final OtpWidgetGateway _otpWidget;

  static final _noSession = Options(extra: {AuthInterceptor.skipAuth: true});

  /// The widget's open request. [token] is kept once the code is accepted, so a
  /// retry after a network failure does not ask the provider twice.
  ({
    OtpWidgetConfig config,
    String mobile,
    String requestId,
    String? code,
    String? token,
  })?
  _pending;

  @override
  Future<Result<void>> requestCode(String phoneNumber) async {
    try {
      return await runApiCall(() async {
        final config = await _widgetConfig();
        if (config == null) {
          _pending = null;
          await _dio.post<void>(
            '/auth/password/forgot',
            data: {'phoneNumber': phoneNumber},
            options: _noSession,
          );
          return;
        }

        final identifier = phoneNumber.replaceFirst('+', '');
        final earlier = _pending;
        var requestId = earlier?.mobile == identifier
            ? earlier!.requestId
            : null;
        if (requestId != null) {
          try {
            await _otpWidget.resend(config, requestId);
          } on OtpWidgetException {
            // The earlier request can no longer be resent: start a new one.
            requestId = null;
          }
        }
        requestId ??= await _otpWidget.send(config, identifier);
        _pending = (
          config: config,
          mobile: identifier,
          requestId: requestId,
          code: null,
          token: null,
        );
      });
    } on OtpWidgetException catch (e) {
      return Err(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Result<void>> resetPassword({
    required String phoneNumber,
    required String code,
    required String newPassword,
  }) async {
    final entered = code.trim();
    try {
      return await runApiCall(() async {
        final pending = _pending;
        if (pending == null) {
          await _dio.post<void>(
            '/auth/password/reset',
            data: {
              'phoneNumber': phoneNumber,
              'code': entered,
              'newPassword': newPassword,
            },
            options: _noSession,
          );
          return;
        }

        var token = pending.code == entered ? pending.token : null;
        if (token == null) {
          token = await _otpWidget.verify(
            pending.config,
            pending.requestId,
            entered,
          );
          _pending = (
            config: pending.config,
            mobile: pending.mobile,
            requestId: pending.requestId,
            code: entered,
            token: token,
          );
        }
        await _dio.post<void>(
          '/auth/password/reset/widget',
          data: {
            'phoneNumber': phoneNumber,
            'accessToken': token,
            'newPassword': newPassword,
          },
          options: _noSession,
        );
        _pending = null;
      });
    } on OtpWidgetException {
      return const Err(InvalidOtpFailure());
    }
  }

  /// Null when the API sends the codes itself.
  Future<OtpWidgetConfig?> _widgetConfig() async {
    final data = (await _dio.get<Map<String, dynamic>>(
      '/auth/methods',
      options: _noSession,
    )).data;
    final id = data?['otpWidgetId'] as String?;
    final token = data?['otpWidgetToken'] as String?;
    return id == null || token == null
        ? null
        : OtpWidgetConfig(widgetId: id, token: token);
  }
}
