import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../../../core/notifications/notification_service.dart';
import '../domain/account.dart';
import 'profile_cubit.dart';

/// More → Delete account. The state is "a request is in flight".
@injectable
class DeleteAccountCubit extends Cubit<bool> {
  DeleteAccountCubit(this._repository, this._profile, this._notifications)
    : super(false);

  final AccountRepository _repository;
  final ProfileCubit _profile;
  final NotificationService _notifications;

  /// An account that signs in another way has no password to ask for.
  bool get hasPassword => _profile.state.data?.hasPassword ?? true;

  /// Null on success, else why the API refused (e.g. a wrong password).
  Future<Failure?> submit(String password) async {
    if (state) return null;
    emit(true);
    final result = await _repository.deleteAccount(
      password: hasPassword ? password : null,
    );
    if (!isClosed) emit(false);
    switch (result) {
      case Err<void>(:final failure):
        return failure;
      case Ok<void>():
        // The server has removed everything; clear this phone as Log out does.
        await _notifications.dispose();
        await _repository.signOut();
        return null;
    }
  }
}
