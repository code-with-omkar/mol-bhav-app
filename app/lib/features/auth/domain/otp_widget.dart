import 'package:equatable/equatable.dart';

/// The provider's OTP widget, as the API describes it. Both values are made to
/// be shipped to apps; the account key stays on the server.
class OtpWidgetConfig extends Equatable {
  const OtpWidgetConfig({required this.widgetId, required this.token});

  final String widgetId;
  final String token;

  @override
  List<Object?> get props => [widgetId, token];
}

/// The provider refused: a wrong or expired code, a blocked number, or a
/// widget that is not set up. [message] is the provider's own wording.
class OtpWidgetException implements Exception {
  const OtpWidgetException([this.message]);

  final String? message;

  @override
  String toString() => 'OtpWidgetException: ${message ?? 'refused'}';
}

/// Sends and checks login codes through the provider. Network problems surface
/// as `DioException`, refusals as [OtpWidgetException].
abstract interface class OtpWidgetGateway {
  /// [identifier] is the mobile number with country code and no `+`.
  /// Returns the request id used to resend and verify.
  Future<String> send(OtpWidgetConfig config, String identifier);

  Future<void> resend(OtpWidgetConfig config, String requestId);

  /// Returns the token the API exchanges for a session.
  Future<String> verify(OtpWidgetConfig config, String requestId, String code);
}
