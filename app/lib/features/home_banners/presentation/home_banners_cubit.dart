import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/result.dart';
import '../domain/home_banners.dart';

/// The carousel on Home. A failed read keeps what was last shown (or nothing):
/// a missing banner is never worth an error on the home screen.
@lazySingleton
class HomeBannersCubit extends Cubit<HomeBanners> {
  HomeBannersCubit(this._repository) : super(const HomeBanners());

  final HomeBannersRepository _repository;

  Future<void> load() async {
    final result = await _repository.get();
    if (isClosed) return;
    if (result case Ok<HomeBanners>(:final value)) emit(value);
  }
}
