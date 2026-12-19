import 'package:equatable/equatable.dart';

import '../../../core/error/result.dart';

enum HomeBannerKind {
  ad('Ad'),
  info('Info');

  const HomeBannerKind(this.wire);

  /// The name the API uses.
  final String wire;

  static HomeBannerKind fromWire(String value) =>
      HomeBannerKind.values.firstWhere(
        (k) => k.wire.toLowerCase() == value.toLowerCase(),
        orElse: () => info,
      );
}

/// The shapes an admin can choose for a banner (width:height).
const homeBannerRatios = ['16:9', '3:1', '4:3', '1:1'];

/// Width divided by height of a `w:h` shape, e.g. `16:9` → 1.78.
double homeBannerRatioValue(String aspectRatio) {
  final parts = aspectRatio.split(':');
  final w = parts.isEmpty ? null : double.tryParse(parts.first);
  final h = parts.length < 2 ? null : double.tryParse(parts[1]);
  return w == null || h == null || w <= 0 || h <= 0 ? 16 / 9 : w / h;
}

class HomeBanner extends Equatable {
  const HomeBanner({
    required this.id,
    required this.kind,
    required this.imageUrl,
    required this.linkUrl,
    required this.title,
    required this.sortOrder,
    required this.isActive,
    this.aspectRatio = '16:9',
  });

  final String id;
  final HomeBannerKind kind;

  /// Full address of the picture.
  final String imageUrl;

  /// An https address or an in-app path (starts with `/`); null when a tap
  /// does nothing.
  final String? linkUrl;

  /// Admin's note; empty for users.
  final String title;
  final int sortOrder;
  final bool isActive;

  /// This banner's own shape as `w:h`; banners with the same shape share a row.
  final String aspectRatio;

  double get ratio => homeBannerRatioValue(aspectRatio);

  HomeBanner copyWith({int? sortOrder, bool? isActive, String? aspectRatio}) =>
      HomeBanner(
        id: id,
        kind: kind,
        imageUrl: imageUrl,
        linkUrl: linkUrl,
        title: title,
        sortOrder: sortOrder ?? this.sortOrder,
        isActive: isActive ?? this.isActive,
        aspectRatio: aspectRatio ?? this.aspectRatio,
      );

  @override
  List<Object?> get props => [
    id,
    kind,
    imageUrl,
    linkUrl,
    title,
    sortOrder,
    isActive,
    aspectRatio,
  ];
}

/// Banners that share one shape: one row on Home.
class HomeBannerRow extends Equatable {
  const HomeBannerRow({required this.aspectRatio, required this.items});

  final String aspectRatio;
  final List<HomeBanner> items;

  double get ratio => homeBannerRatioValue(aspectRatio);

  @override
  List<Object?> get props => [aspectRatio, items];
}

/// Every banner. Each has its own shape; Home shows one row per shape.
class HomeBanners extends Equatable {
  const HomeBanners({this.items = const []});

  final List<HomeBanner> items;

  /// The banners grouped by shape, in the order each shape first appears.
  List<HomeBannerRow> get rows {
    final byShape = <String, List<HomeBanner>>{};
    for (final b in items) {
      byShape.putIfAbsent(b.aspectRatio, () => []).add(b);
    }
    return [
      for (final e in byShape.entries)
        HomeBannerRow(aspectRatio: e.key, items: e.value),
    ];
  }

  @override
  List<Object?> get props => [items];
}

abstract interface class HomeBannersRepository {
  Future<Result<HomeBanners>> get();

  Future<Result<HomeBanners>> getForEditing();

  Future<Result<void>> add({
    required List<int> bytes,
    required String fileName,
    required String contentType,
    required String title,
    required HomeBannerKind kind,
    required String? linkUrl,
    required int sortOrder,
    required String aspectRatio,
  });

  Future<Result<void>> update(HomeBanner banner);

  Future<Result<void>> remove(String id);
}
