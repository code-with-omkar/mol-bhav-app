import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/result.dart';
import '../../../core/network/api_call.dart';
import '../../../core/network/json.dart';
import '../domain/home_banners.dart';

/// `GET /home-banners`, and for admins `/home-banners/admin`, `POST`, `PUT`,
/// `DELETE`, `PUT /home-banners/ratio`.
@LazySingleton(as: HomeBannersRepository)
class HomeBannersRepositoryImpl implements HomeBannersRepository {
  HomeBannersRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<Result<HomeBanners>> get() => _read('/home-banners');

  @override
  Future<Result<HomeBanners>> getForEditing() => _read('/home-banners/admin');

  Future<Result<HomeBanners>> _read(String path) => runApiCall(
    () async => _parse((await _dio.get<Map<String, dynamic>>(path)).data!),
  );

  @override
  Future<Result<void>> add({
    required List<int> bytes,
    required String fileName,
    required String contentType,
    required String title,
    required HomeBannerKind kind,
    required String? linkUrl,
    required int sortOrder,
  }) => runApiCall(
    () => _dio.post<void>(
      '/home-banners',
      data: FormData.fromMap({
        'file': MultipartFile.fromBytes(
          bytes,
          filename: fileName,
          contentType: DioMediaType.parse(contentType),
        ),
        'title': title,
        'kind': kind.wire,
        if (linkUrl != null && linkUrl.isNotEmpty) 'linkUrl': linkUrl,
        'sortOrder': sortOrder.toString(),
      }),
    ),
  );

  @override
  Future<Result<void>> update(HomeBanner banner) => runApiCall(
    () => _dio.put<void>(
      '/home-banners/${banner.id}',
      data: {
        'title': banner.title,
        'kind': banner.kind.wire,
        'linkUrl': banner.linkUrl,
        'sortOrder': banner.sortOrder,
        'isActive': banner.isActive,
      },
    ),
  );

  @override
  Future<Result<void>> remove(String id) =>
      runApiCall(() => _dio.delete<void>('/home-banners/$id'));

  @override
  Future<Result<void>> setRatio(String ratio) => runApiCall(
    () => _dio.put<void>('/home-banners/ratio', data: {'aspectRatio': ratio}),
  );

  HomeBanners _parse(Map<String, dynamic> j) {
    final base = _dio.options.baseUrl.replaceAll(RegExp(r'/+$'), '');
    return HomeBanners(
      aspectRatio: j.str('aspectRatio'),
      items: j.list(
        'items',
        (b) => HomeBanner(
          id: b.str('id'),
          kind: HomeBannerKind.fromWire(b.str('kind')),
          imageUrl: '$base/${b.str('imagePath')}',
          linkUrl: b.strOrNull('linkUrl'),
          title: b.strOrNull('title') ?? '',
          sortOrder: b.integer('sortOrder'),
          isActive: b.flag('isActive'),
        ),
      ),
    );
  }
}
