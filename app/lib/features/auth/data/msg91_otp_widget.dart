import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../domain/otp_widget.dart';

/// MSG91's OTP widget endpoints (what its Flutter SDK calls), on a client of
/// its own: our session token must never be sent to another service.
@LazySingleton(as: OtpWidgetGateway)
class Msg91OtpWidgetGateway implements OtpWidgetGateway {
  Msg91OtpWidgetGateway() : _dio = _client();

  /// For tests.
  Msg91OtpWidgetGateway.using(this._dio);

  final Dio _dio;

  static Dio _client() => Dio(
    BaseOptions(
      baseUrl: 'https://control.msg91.com/api/v5/widget',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  @override
  Future<String> send(OtpWidgetConfig config, String identifier) =>
      _post(config, '/sendOtpMobile', {'identifier': identifier});

  @override
  Future<void> resend(OtpWidgetConfig config, String requestId) =>
      _post(config, '/retryOtp', {'reqId': requestId});

  @override
  Future<String> verify(
    OtpWidgetConfig config,
    String requestId,
    String code,
  ) => _post(config, '/verifyOtp', {'reqId': requestId, 'otp': code.trim()});

  static const _maxRedirects = 3;

  /// Redirects are followed here, so only to MSG91's own hosts.
  static final _keepRedirects = Options(
    followRedirects: false,
    validateStatus: (status) => status != null && status < 400,
  );

  static bool _isRedirect(Response<dynamic> response) {
    final status = response.statusCode ?? 0;
    return status >= 300 && status < 400;
  }

  static Uri _redirectTarget(Response<dynamic> response) {
    final location = response.headers.value('location');
    final target = location == null
        ? null
        : response.requestOptions.uri.resolve(location);
    if (target == null ||
        target.scheme != 'https' ||
        !target.host.endsWith('.msg91.com')) {
      throw const OtpWidgetException();
    }
    return target;
  }

  /// Every answer is `{type, message}`; on success `message` carries the value.
  Future<String> _post(
    OtpWidgetConfig config,
    String path,
    Map<String, dynamic> body,
  ) async {
    var response = await _dio.post<dynamic>(
      path,
      data: {'widgetId': config.widgetId, 'tokenAuth': config.token, ...body},
      options: _keepRedirects,
    );
    // MSG91 answers a POST with a redirect to where the result is read.
    for (var hop = 0; hop < _maxRedirects && _isRedirect(response); hop++) {
      response = await _dio.getUri<dynamic>(
        _redirectTarget(response),
        options: _keepRedirects,
      );
    }
    final data = response.data;
    if (data is! Map) throw const OtpWidgetException();
    final message = data['message']?.toString();
    if (data['type']?.toString().toLowerCase() != 'success') {
      throw OtpWidgetException(message);
    }
    final token = data['access-token']?.toString() ?? message;
    if (token == null || token.isEmpty) throw const OtpWidgetException();
    return token;
  }
}
