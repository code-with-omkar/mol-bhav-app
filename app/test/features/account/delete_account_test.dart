import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mol_bhav/core/error/failure.dart';
import 'package:mol_bhav/core/error/result.dart';
import 'package:mol_bhav/core/notifications/notification_service.dart';
import 'package:mol_bhav/core/utils/data_state.dart';
import 'package:mol_bhav/features/account/domain/account.dart';
import 'package:mol_bhav/features/account/presentation/delete_account_cubit.dart';
import 'package:mol_bhav/features/account/presentation/profile_cubit.dart';
import 'package:mol_bhav/features/app_features/data/app_features_data.dart';
import 'package:mol_bhav/features/app_features/domain/app_features.dart';

class _MockRepository extends Mock implements AccountRepository {}

class _MockProfile extends Mock implements ProfileCubit {}

class _MockNotifications extends Mock implements NotificationService {}

void main() {
  late _MockRepository repository;
  late _MockNotifications notifications;
  late DeleteAccountCubit cubit;

  setUp(() {
    repository = _MockRepository();
    notifications = _MockNotifications();
    final profile = _MockProfile();
    // No profile loaded: a password is assumed.
    when(() => profile.state).thenReturn(const DataState<AccountProfile>());
    when(() => notifications.dispose()).thenAnswer((_) async {});
    when(() => repository.signOut()).thenAnswer((_) async {});
    cubit = DeleteAccountCubit(repository, profile, notifications);
  });

  test('a deleted account is signed out on this phone', () async {
    when(() => repository.deleteAccount(password: 'secret'))
        .thenAnswer((_) async => const Ok<void>(null));

    expect(await cubit.submit('secret'), isNull);

    verify(() => repository.signOut()).called(1);
  });

  test('a refused deletion keeps the session', () async {
    const refused = ServerFailure(message: 'The password is incorrect.');
    when(() => repository.deleteAccount(password: 'wrong'))
        .thenAnswer((_) async => const Err<void>(refused));

    expect(await cubit.submit('wrong'), refused);

    verifyNever(() => repository.signOut());
  });

  test('paid plans stay off until the server turns them on', () {
    expect(
      AppFeaturesRepositoryImpl.parse(const [])[AppFeature.subscriptions],
      isFalse,
    );
    expect(
      AppFeaturesRepositoryImpl.parse(const [
        {'feature': 'Subscriptions', 'isEnabled': true},
      ])[AppFeature.subscriptions],
      isTrue,
    );
  });
}
