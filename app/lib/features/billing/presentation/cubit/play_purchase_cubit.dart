import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/payments/play_billing_service.dart';
import '../../../../core/session/token_renewal.dart';
import '../../../account/presentation/profile_cubit.dart';
import '../../domain/billing.dart';

sealed class PlayPurchaseState extends Equatable {
  const PlayPurchaseState();

  @override
  List<Object?> get props => [];
}

/// Asking Google Play for the product and its price.
final class PlayLoading extends PlayPurchaseState {
  const PlayLoading();
}

/// Ready to buy. [price] is the text Google Play shows, e.g. "₹49.00".
final class PlayReady extends PlayPurchaseState {
  const PlayReady(this.price);

  final String price;

  @override
  List<Object?> get props => [price];
}

/// Google Play's own sheet is open, or the payment is still pending (UPI and
/// other slow methods can take a while).
final class PlayPurchasing extends PlayPurchaseState {
  const PlayPurchasing({this.pending = false});

  final bool pending;

  @override
  List<Object?> get props => [pending];
}

/// Paid; the API is confirming. The page blocks the screen.
final class PlayVerifying extends PlayPurchaseState {
  const PlayVerifying();
}

final class PlaySuccess extends PlayPurchaseState {
  const PlaySuccess(this.subscription);

  final Subscription subscription;

  @override
  List<Object?> get props => [subscription];
}

enum PlayFailureKind {
  /// Google Play is missing, or does not list this plan.
  unavailable,

  /// Google Play reported an error; see [PlayFailure.message].
  store,

  /// Paid, but the API could not confirm yet; Google Play delivers the
  /// purchase again next time the app opens.
  confirmationPending,

  /// The API refused the purchase; see [PlayFailure.failure].
  rejected,
}

final class PlayFailure extends PlayPurchaseState {
  const PlayFailure(this.kind, {this.failure, this.message});

  final PlayFailureKind kind;
  final Failure? failure;
  final String? message;

  @override
  List<Object?> get props => [kind, failure, message];
}

/// Buying a plan through Google Play, and turning the purchase into Pro.
///
/// The phone only reports a purchase token. The API asks Google what it is
/// worth, so nothing sent from here can grant Pro by itself. After a confirmed
/// purchase the shared profile is refreshed and the access token renewed (the
/// API reads the tier from its claims).
///
/// Built by hand, so no injectable codegen run is needed.
class PlayPurchaseCubit extends Cubit<PlayPurchaseState> {
  PlayPurchaseCubit(
    this._play,
    this._repository,
    this._profile,
    this._tokens,
  ) : super(const PlayLoading()) {
    _updates = _play.purchaseUpdates.listen(
      (purchases) => unawaited(_onPurchases(purchases)),
      onError: (Object error) => _emit(
        PlayFailure(PlayFailureKind.store, message: error.toString()),
      ),
    );
  }

  final PlayBillingService _play;
  final BillingRepository _repository;
  final ProfileCubit _profile;
  final TokenRenewal _tokens;

  late final StreamSubscription<List<PurchaseDetails>> _updates;
  ProductDetails? _product;
  bool _confirming = false;

  Future<void> loadProduct(Plan plan) async {
    emit(const PlayLoading());
    final productId = plan.googlePlayProductId;
    if (productId == null || !await _play.isAvailable()) {
      emit(const PlayFailure(PlayFailureKind.unavailable));
      return;
    }
    final product = await _play.findProduct(productId, plan.googlePlayBasePlanId);
    if (isClosed) return;
    if (product == null) {
      emit(const PlayFailure(PlayFailureKind.unavailable));
      return;
    }
    _product = product;
    emit(PlayReady(product.price));
  }

  Future<void> buy() async {
    final product = _product;
    final userId = _profile.state.data?.userId;
    if (product == null || userId == null) return;
    if (state is PlayPurchasing || state is PlayVerifying) return;

    emit(const PlayPurchasing());
    final started = await _play.buy(product, userId: userId);
    if (!started && !isClosed && state is PlayPurchasing) {
      emit(const PlayFailure(PlayFailureKind.store));
    }
  }

  Future<void> _onPurchases(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      switch (purchase.status) {
        case PurchaseStatus.pending:
          _emit(const PlayPurchasing(pending: true));
        case PurchaseStatus.canceled:
          // Closing the sheet is a choice, not an error.
          _emit(_product == null ? const PlayLoading() : PlayReady(_product!.price));
        case PurchaseStatus.error:
          _emit(
            PlayFailure(
              PlayFailureKind.store,
              message: purchase.error?.message,
            ),
          );
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          await _confirm(purchase);
      }
    }
  }

  Future<void> _confirm(PurchaseDetails purchase) async {
    if (_confirming) return;
    _confirming = true;
    try {
      _emit(const PlayVerifying());
      final result = await _repository.verifyGooglePlayPurchase(
        purchase.verificationData.serverVerificationData,
      );
      switch (result) {
        case Ok(value: final subscription):
          // Only now is the purchase done with; until then Play keeps
          // delivering it.
          if (purchase.pendingCompletePurchase) await _play.complete(purchase);
          await _tokens.renewNow();
          await _profile.refresh();
          _emit(PlaySuccess(subscription));
        case Err(:final failure) when _isRetryable(failure):
          _emit(const PlayFailure(PlayFailureKind.confirmationPending));
        case Err(:final failure):
          _emit(PlayFailure(PlayFailureKind.rejected, failure: failure));
      }
    } finally {
      _confirming = false;
    }
  }

  void _emit(PlayPurchaseState next) {
    if (!isClosed) emit(next);
  }

  /// A lost connection or a server hiccup may pass; a refused purchase will
  /// not.
  static bool _isRetryable(Failure failure) => switch (failure) {
    NetworkFailure() => true,
    // 409 is "belongs to another account": retrying cannot change that.
    ServerFailure(:final statusCode) => statusCode == null || statusCode >= 500,
    _ => false,
  };

  @override
  Future<void> close() async {
    await _updates.cancel();
    return super.close();
  }
}
