import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../../../core/utils/data_state.dart';
import '../../home_banners/domain/home_banners.dart';
import '../../home_banners/presentation/home_banners_cubit.dart';

class AdminBannersState extends Equatable {
  const AdminBannersState({
    this.banners = const DataState(),
    this.busy = false,
    this.saves = 0,
    this.failure,
  });

  final DataState<HomeBanners> banners;

  /// An upload, edit or removal is in progress.
  final bool busy;

  /// How many changes succeeded; the page shows "Saved" when it grows.
  final int saves;

  /// Why the last change failed (shown once, then cleared).
  final Failure? failure;

  AdminBannersState copyWith({
    DataState<HomeBanners>? banners,
    bool? busy,
    int? saves,
    Failure? Function()? failure,
  }) => AdminBannersState(
    banners: banners ?? this.banners,
    busy: busy ?? this.busy,
    saves: saves ?? this.saves,
    failure: failure != null ? failure() : this.failure,
  );

  @override
  List<Object?> get props => [banners, busy, saves, failure];
}

/// Admin: the Home carousel's pictures and their shared shape.
@injectable
class AdminBannersCubit extends Cubit<AdminBannersState> {
  AdminBannersCubit(this._repository, this._userBanners)
    : super(const AdminBannersState());

  final HomeBannersRepository _repository;

  /// The carousel users' Home reads; refreshed after a change so an admin
  /// viewing the app as a user sees it at once.
  final HomeBannersCubit _userBanners;

  Future<void> load() async {
    emit(state.copyWith(banners: DataState.loading(data: state.banners.data)));
    final result = await _repository.getForEditing();
    if (isClosed) return;
    emit(state.copyWith(banners: DataState.fromResult(result)));
  }

  Future<void> add({
    required List<int> bytes,
    required String fileName,
    required String contentType,
    required String title,
    required HomeBannerKind kind,
    required String? linkUrl,
  }) => _change(
    () => _repository.add(
      bytes: bytes,
      fileName: fileName,
      contentType: contentType,
      title: title,
      kind: kind,
      linkUrl: linkUrl,
      sortOrder: (state.banners.data?.items.length ?? 0) + 1,
    ),
  );

  Future<void> update(HomeBanner banner) =>
      _change(() => _repository.update(banner));

  Future<void> remove(String id) => _change(() => _repository.remove(id));

  Future<void> setRatio(String ratio) =>
      _change(() => _repository.setRatio(ratio));

  /// Moves a banner one place earlier or later in the carousel.
  Future<void> move(HomeBanner banner, int by) async {
    final items = [...?state.banners.data?.items];
    final from = items.indexWhere((b) => b.id == banner.id);
    final to = from + by;
    if (from < 0 || to < 0 || to >= items.length) return;
    items.insert(to, items.removeAt(from));
    // Renumber so the order is stored explicitly.
    await _change(() async {
      for (var i = 0; i < items.length; i++) {
        final b = items[i];
        if (b.sortOrder == i + 1) continue;
        final saved = await _repository.update(
          HomeBanner(
            id: b.id,
            kind: b.kind,
            imageUrl: b.imageUrl,
            linkUrl: b.linkUrl,
            title: b.title,
            sortOrder: i + 1,
            isActive: b.isActive,
          ),
        );
        if (saved is Err<void>) return saved;
      }
      return const Ok<void>(null);
    });
  }

  Future<void> _change(Future<Result<void>> Function() action) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true, failure: () => null));
    final result = await action();
    if (isClosed) return;
    switch (result) {
      case Err<void>(:final failure):
        emit(state.copyWith(busy: false, failure: () => failure));
      case Ok<void>():
        final fresh = await _repository.getForEditing();
        if (isClosed) return;
        emit(
          state.copyWith(
            busy: false,
            saves: state.saves + 1,
            banners: DataState.fromResult(fresh),
          ),
        );
        await _userBanners.load();
    }
  }

  void failureShown() => emit(state.copyWith(failure: () => null));
}
