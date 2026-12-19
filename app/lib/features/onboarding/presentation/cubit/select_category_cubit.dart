import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/statuses.dart';
import '../../domain/entities/onboarding_entities.dart';
import '../../domain/usecases/onboarding_usecases.dart';

class SelectCategoryState extends Equatable {
  const SelectCategoryState({
    this.status = LoadStatus.initial,
    this.categories = const [],
    this.failure,
    this.selected = const {},
    this.submitStatus = SubmitStatus.idle,
    this.submitFailure,
  });

  final LoadStatus status;
  final List<ProcurementCategory> categories;
  final Failure? failure;
  final Set<String> selected;
  final SubmitStatus submitStatus;
  final Failure? submitFailure;

  /// The one launched category, when there is nothing to choose between.
  ProcurementCategory? get onlyCategory {
    final available = categories.where((c) => c.isAvailable).toList();
    return available.length == 1 ? available.single : null;
  }

  bool get canSubmit =>
      selected.isNotEmpty && submitStatus != SubmitStatus.submitting;

  SelectCategoryState copyWith({
    LoadStatus? status,
    List<ProcurementCategory>? categories,
    Failure? failure,
    Set<String>? selected,
    SubmitStatus? submitStatus,
    Failure? submitFailure,
  }) {
    return SelectCategoryState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      failure: failure,
      selected: selected ?? this.selected,
      submitStatus: submitStatus ?? this.submitStatus,
      submitFailure: submitFailure,
    );
  }

  @override
  List<Object?> get props => [
    status,
    categories,
    failure,
    selected,
    submitStatus,
    submitFailure,
  ];
}

@injectable
class SelectCategoryCubit extends Cubit<SelectCategoryState> {
  SelectCategoryCubit(
    this._getCategories,
    this._saveCategories,
    this._getSavedProfile,
  ) : super(const SelectCategoryState());

  final GetCategories _getCategories;
  final SaveCategories _saveCategories;
  final GetSavedProfile _getSavedProfile;

  /// With [prefill] the saved categories start selected.
  Future<void> load({bool prefill = false}) async {
    emit(state.copyWith(status: LoadStatus.loading));
    final (result, saved) = await (
      _getCategories(),
      prefill ? _getSavedProfile() : Future.value(null),
    ).wait;
    final savedCodes = saved?.fold((_) => null, (p) => p.categoryCodes);
    emit(
      result.fold(
        (failure) =>
            state.copyWith(status: LoadStatus.failure, failure: failure),
        (categories) {
          final available = categories.where((c) => c.isAvailable).toList();
          return state.copyWith(
            status: LoadStatus.ready,
            categories: categories,
            // One category is chosen for the user.
            selected: available.length == 1
                ? {available.single.id}
                : savedCodes == null
                ? null
                : {
                    for (final c in categories)
                      if (c.isAvailable && savedCodes.contains(c.code)) c.id,
                  },
          );
        },
      ),
    );
  }

  /// Adds or removes a launched category; unavailable ones are ignored.
  void toggle(String id) {
    final category = state.categories.where((c) => c.id == id).firstOrNull;
    if (category == null || !category.isAvailable) return;
    final next = {...state.selected};
    if (!next.remove(id)) next.add(id);
    emit(state.copyWith(selected: next, submitStatus: SubmitStatus.idle));
  }

  Future<void> submit() async {
    if (!state.canSubmit) return;
    emit(state.copyWith(submitStatus: SubmitStatus.submitting));
    final result = await _saveCategories(state.selected);
    emit(
      result.fold(
        (failure) => state.copyWith(
          submitStatus: SubmitStatus.failure,
          submitFailure: failure,
        ),
        (_) => state.copyWith(submitStatus: SubmitStatus.success),
      ),
    );
  }
}
