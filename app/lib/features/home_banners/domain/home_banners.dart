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

/// The shapes an admin can choose for the carousel (width:height).
const homeBannerRatios = ['16:9', '3:1', '4:3', '1:1'];

class HomeBanner extends Equatable {
  const HomeBanner({
    required this.id,
    required this.kind,
    required this.imageUrl,
    required this.linkUrl,
    required this.title,
    required this.sortOrder,
    required this.isActive,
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

  @override
  List<Object?> get props => [
    id,
    kind,
    imageUrl,
    linkUrl,
    title,
    sortOrder,
    isActive,
  ];
}

/// The carousel and the one shape all its pictures share.
class HomeBanners extends Equatable {
  const HomeBanners({this.aspectRatio = '16:9', this.items = const []});

  final String aspectRatio;
  final List<HomeBanner> items;

  /// Width divided by height of the shape, e.g. `16:9` → 1.78.
  double get ratio {
    final parts = aspectRatio.split(':');
    final w = parts.isEmpty ? null : double.tryParse(parts.first);
    final h = parts.length < 2 ? null : double.tryParse(parts[1]);
    return w == null || h == null || w <= 0 || h <= 0 ? 16 / 9 : w / h;
  }

  @override
  List<Object?> get props => [aspectRatio, items];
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
  });

  Future<Result<void>> update(HomeBanner banner);

  Future<Result<void>> remove(String id);

  Future<Result<void>> setRatio(String ratio);
}
