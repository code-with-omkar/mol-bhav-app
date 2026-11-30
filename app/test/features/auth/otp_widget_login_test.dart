import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mol_bhav/core/error/result.dart';
import 'package:mol_bhav/core/session/session_manager.dart';
import 'package:mol_bhav/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:mol_bhav/features/auth/data/models/auth_models.dart';
import 'package:mol_bhav/features/auth/data/msg91_otp_widget.dart';
import 'package:mol_bhav/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:mol_bhav/features/auth/domain/auth_failures.dart';
import 'package:mol_bhav/features/auth/domain/entities/mobile_number.dart';
import 'package:mol_bhav/features/auth/domain/otp_widget.dart';

class _MockRemote extends Mock implements AuthRemoteDataSource {}

class _MockSession extends Mock implements SessionManager {}

class _MockGateway extends Mock implements OtpWidgetGateway {}

/// With the widget on, codes go through the provider and the API only gets the
/// provider's token.
void main() {
  const config = OtpWidgetConfig(widgetId: 'w', token: 't');
  final mobile = MobileNumber.tryParse('9876543210')!;
  late _MockRemote remote;
  late _MockGateway gateway;
  late AuthRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(config));

  setUp(() async {
    remote = _MockRemote();
    gateway = _MockGateway();
    repository = AuthRepositoryImpl(remote, _MockSession(), gateway);
    when(remote.getLoginMethods).thenAnswer(
      (_) async => LoginMethodsResponse.fromJson(const {
        'otp': true,
        'password': true,
        'otpWidgetId': 'w',
        'otpWidgetToken': 't',
      }),
    );
    when(() => gateway.send(any(), '919876543210'))
        .thenAnswer((_) async => 'req-1');
    when(() => gateway.resend(any(), any())).thenAnswer((_) async {});
    await repository.getLoginMethods();
  });

  test('the code is sent by the widget, not by our API', () async {
    final result = await repository.requestOtp(mobile);

    expect(result, isA<Ok<Object?>>());
    verifyNever(() => remote.requestOtp(any()));
  });

  test('asking again resends the same request', () async {
    await repository.requestOtp(mobile);
    await repository.requestOtp(mobile);

    verify(() => gateway.send(any(), '919876543210')).called(1);
    verify(() => gateway.resend(any(), 'req-1')).called(1);
  });

  test('a wrong code never reaches our API', () async {
    when(() => gateway.verify(any(), 'req-1', '000000'))
        .thenThrow(const OtpWidgetException('invalid otp'));
    await repository.requestOtp(mobile);

    final result = await repository.verifyOtp(mobile: mobile, code: '000000');

    expect((result as Err).failure, const InvalidOtpFailure());
    verifyNever(() => remote.verifyOtpWidget(any(), any()));
  });

  test('the gateway reads the value or the refusal from the answer', () async {
    final dio = Dio();
    var answer = <String, dynamic>{'type': 'success', 'message': 'req-9'};
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) => handler.resolve(
          Response<dynamic>(requestOptions: options, data: answer),
        ),
      ),
    );
    final widget = Msg91OtpWidgetGateway.using(dio);

    expect(await widget.send(config, '919876543210'), 'req-9');

    answer = {'type': 'error', 'message': 'invalid otp'};
    expect(
      () => widget.verify(config, 'req-9', '1'),
      throwsA(isA<OtpWidgetException>()),
    );
  });

  test('a redirect is followed, but only to MSG91', () async {
    for (final (host, followed) in [
      ('otpwidget.msg91.com', true),
      ('evil.example', false),
    ]) {
      final visited = <String>[];
      final dio = Dio(
        BaseOptions(baseUrl: 'https://control.msg91.com/api/v5/widget'),
      );
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            visited.add(options.uri.host);
            final first = options.method == 'POST';
            handler.resolve(
              Response<dynamic>(
                requestOptions: options,
                statusCode: first ? 302 : 200,
                headers: Headers.fromMap({
                  if (first) 'location': ['https://$host/api/sendOtpMobile'],
                }),
                data: first ? '' : {'type': 'success', 'message': 'req-7'},
              ),
            );
          },
        ),
      );
      final sending = Msg91OtpWidgetGateway.using(dio)
          .send(config, '919876543210');

      if (followed) {
        expect(await sending, 'req-7');
        expect(visited, ['control.msg91.com', host]);
      } else {
        await expectLater(sending, throwsA(isA<OtpWidgetException>()));
        expect(visited, ['control.msg91.com']);
      }
    }
  });
}
