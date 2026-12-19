import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mol_bhav/core/error/result.dart';
import 'package:mol_bhav/features/auth/data/password_reset_data.dart';
import 'package:mol_bhav/features/auth/domain/auth_failures.dart';
import 'package:mol_bhav/features/auth/domain/otp_widget.dart';

class _MockGateway extends Mock implements OtpWidgetGateway {}

void main() {
  const config = OtpWidgetConfig(widgetId: 'w', token: 't');
  late _MockGateway gateway;
  late List<RequestOptions> sent;
  late bool resetFails;
  late bool widgetOn;
  late PasswordResetRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(config));

  setUp(() {
    gateway = _MockGateway();
    sent = [];
    resetFails = false;
    widgetOn = true;
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          sent.add(options);
          if (options.path == '/auth/password/reset/widget' && resetFails) {
            handler.reject(
              DioException(
                requestOptions: options,
                type: DioExceptionType.connectionError,
              ),
            );
            return;
          }
          handler.resolve(
            Response<Map<String, dynamic>>(
              requestOptions: options,
              data: widgetOn
                  ? {'otpWidgetId': 'w', 'otpWidgetToken': 't'}
                  : <String, dynamic>{},
            ),
          );
        },
      ),
    );
    repository = PasswordResetRepositoryImpl(dio, gateway);
    when(() => gateway.send(any(), '919876543210'))
        .thenAnswer((_) async => 'req-1');
    when(() => gateway.verify(any(), 'req-1', '123456'))
        .thenAnswer((_) async => 'proof');
  });

  Future<Result<void>> reset([String code = '123456']) =>
      repository.resetPassword(
        phoneNumber: '+919876543210',
        code: code,
        newPassword: 'Secret@12345',
      );

  List<String> paths() => [for (final r in sent) r.path];

  test('the code goes by SMS and the API gets the proof', () async {
    await repository.requestCode('+919876543210');
    final result = await reset();

    expect(result, isA<Ok<void>>());
    expect(paths(), ['/auth/methods', '/auth/password/reset/widget']);
    expect((sent.last.data as Map)['accessToken'], 'proof');
  });

  test('a wrong code never reaches the API', () async {
    when(() => gateway.verify(any(), 'req-1', '000000'))
        .thenThrow(const OtpWidgetException('invalid otp'));
    await repository.requestCode('+919876543210');

    final result = await reset('000000');

    expect((result as Err<void>).failure, const InvalidOtpFailure());
    expect(paths(), ['/auth/methods']);
  });

  test('retrying after a network failure does not verify twice', () async {
    await repository.requestCode('+919876543210');
    resetFails = true;
    await reset();
    resetFails = false;

    expect(await reset(), isA<Ok<void>>());
    verify(() => gateway.verify(any(), 'req-1', '123456')).called(1);
  });

  test('without a widget the API sends and checks the code', () async {
    widgetOn = false;

    await repository.requestCode('+919876543210');
    await reset();

    expect(paths(), [
      '/auth/methods',
      '/auth/password/forgot',
      '/auth/password/reset',
    ]);
    verifyNever(() => gateway.send(any(), any()));
  });
}
