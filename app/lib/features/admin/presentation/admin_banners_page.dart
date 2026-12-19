import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../core/utils/statuses.dart';
import '../../../shared/widgets/mb_app_bar.dart';
import '../../../shared/widgets/mb_button.dart';
import '../../../shared/widgets/mb_state_views.dart';
import '../../../shared/widgets/mb_text_field.dart';
import '../../home_banners/domain/home_banners.dart';
import 'admin_banners_cubit.dart';

/// The picture limit the API enforces.
const _maxBytes = 1024 * 1024;

/// Upload, order, hide and remove the pictures in Home's carousel, and choose
/// a shape of its own.
class AdminBannersPage extends StatelessWidget {
  const AdminBannersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AdminBannersCubit>();
    return Scaffold(
      appBar: MbAppBar(title: l10n.adminBannersTitle),
      body: BlocConsumer<AdminBannersCubit, AdminBannersState>(
        listenWhen: (a, b) => b.saves > a.saves || b.failure != null,
        listener: (context, state) {
          final failure = state.failure;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                failure == null
                    ? l10n.adminNoticeSaved
                    : failureMessage(context, failure),
              ),
            ),
          );
          if (failure != null) cubit.failureShown();
        },
        builder: (context, state) {
          final data = state.banners.data;
          if (data == null) {
            return state.banners.status == LoadStatus.failure
                ? MbErrorView(
                    failure: state.banners.failure!,
                    onRetry: cubit.load,
                  )
                : const MbLoadingView();
          }
          return _Body(data: data, busy: state.busy);
        },
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.data, required this.busy});

  final HomeBanners data;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final t = context.mbText;
    return ListView(
      padding: MbSpacing.screenPadding,
      children: [
        Text(l10n.adminBannersIntro, style: t.body.copyWith(color: c.inkMuted)),
        const SizedBox(height: MbSpacing.s4),
        MbButton(
          label: l10n.adminBannersAdd,
          block: true,
          isLoading: busy,
          onPressed: busy ? null : () => _add(context),
        ),
        const SizedBox(height: MbSpacing.s4),
        if (data.items.isEmpty)
          Text(
            l10n.adminBannersEmpty,
            style: t.body.copyWith(color: c.inkMuted),
          )
        else
          for (final banner in data.items)
            _BannerTile(banner: banner, busy: busy),
      ],
    );
  }

  Future<void> _add(BuildContext context) async {
    final cubit = context.read<AdminBannersCubit>();
    final form = await showModalBottomSheet<_NewBanner>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _AddSheet(),
    );
    if (form == null) return;
    await cubit.add(
      bytes: form.bytes,
      fileName: form.fileName,
      contentType: form.contentType,
      title: form.title,
      kind: form.kind,
      linkUrl: form.link,
      aspectRatio: form.aspectRatio,
    );
  }
}

class _BannerTile extends StatelessWidget {
  const _BannerTile({required this.banner, required this.busy});

  final HomeBanner banner;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final t = context.mbText;
    final cubit = context.read<AdminBannersCubit>();
    final kind = banner.kind == HomeBannerKind.ad
        ? l10n.adminBannersKindAd
        : l10n.adminBannersKindInfo;
    return Padding(
      padding: const EdgeInsets.only(bottom: MbSpacing.s4),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: c.border),
          borderRadius: BorderRadius.circular(MbRadius.lg),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: banner.ratio,
              child: ColoredBox(
                color: Colors.white,
                child: CachedNetworkImage(
                  imageUrl: banner.imageUrl,
                  fit: BoxFit.contain,
                  errorWidget: (_, _, _) =>
                      const Center(child: Icon(Icons.broken_image_outlined)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(MbSpacing.s3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    banner.title.isEmpty ? kind : '$kind · ${banner.title}',
                    style: t.title.copyWith(color: c.ink),
                  ),
                  if (banner.linkUrl != null)
                    Text(
                      banner.linkUrl!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: t.caption.copyWith(color: c.inkMuted),
                    ),
                  const SizedBox(height: MbSpacing.s2),
                  Text(
                    l10n.adminBannersShape,
                    style: t.caption.copyWith(color: c.inkMuted),
                  ),
                  Wrap(
                    spacing: MbSpacing.s2,
                    children: [
                      for (final shape in homeBannerRatios)
                        ChoiceChip(
                          label: Text(shape),
                          selected: banner.aspectRatio == shape,
                          onSelected: busy || banner.aspectRatio == shape
                              ? null
                              : (_) => cubit.update(
                                  banner.copyWith(aspectRatio: shape),
                                ),
                        ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.adminBannersVisible,
                          style: t.body.copyWith(color: c.ink),
                        ),
                      ),
                      Switch(
                        value: banner.isActive,
                        onChanged: busy
                            ? null
                            : (v) => cubit.update(banner.copyWith(isActive: v)),
                      ),
                      IconButton(
                        tooltip: l10n.adminBannersMoveUp,
                        onPressed: busy ? null : () => cubit.move(banner, -1),
                        icon: const Icon(Icons.arrow_upward),
                      ),
                      IconButton(
                        tooltip: l10n.adminBannersMoveDown,
                        onPressed: busy ? null : () => cubit.move(banner, 1),
                        icon: const Icon(Icons.arrow_downward),
                      ),
                      IconButton(
                        tooltip: l10n.adminBannersDelete,
                        onPressed: busy ? null : () => _confirmDelete(context),
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<AdminBannersCubit>();
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminBannersDeleteTitle),
        content: Text(l10n.adminBannersDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.adminBannersCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.adminBannersDelete),
          ),
        ],
      ),
    );
    if (yes == true) await cubit.remove(banner.id);
  }
}

class _NewBanner {
  const _NewBanner({
    required this.bytes,
    required this.fileName,
    required this.contentType,
    required this.title,
    required this.kind,
    required this.link,
    required this.aspectRatio,
  });

  final List<int> bytes;
  final String fileName;
  final String contentType;
  final String title;
  final HomeBannerKind kind;
  final String? link;
  final String aspectRatio;
}

class _AddSheet extends StatefulWidget {
  const _AddSheet();

  @override
  State<_AddSheet> createState() => _AddSheetState();
}

class _AddSheetState extends State<_AddSheet> {
  final _title = TextEditingController();
  final _link = TextEditingController();
  HomeBannerKind _kind = HomeBannerKind.ad;
  String _shape = homeBannerRatios.first;
  List<int>? _bytes;
  String _fileName = '';
  String _contentType = 'image/jpeg';
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _link.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['jpg', 'jpeg', 'png', 'webp'],
    );
    if (files case [final file, ...]) {
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      if (bytes.length > _maxBytes) {
        setState(() => _error = context.l10n.adminBannersTooLarge);
        return;
      }
      final name = file.name.toLowerCase();
      setState(() {
        _bytes = bytes;
        _fileName = file.name;
        _contentType = name.endsWith('.png')
            ? 'image/png'
            : name.endsWith('.webp')
            ? 'image/webp'
            : 'image/jpeg';
        _error = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.mbColors;
    final t = context.mbText;
    final bytes = _bytes;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        MbSpacing.s4,
        MbSpacing.s4,
        MbSpacing.s4,
        MbSpacing.s4 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.adminBannersAdd, style: t.title.copyWith(color: c.ink)),
            const SizedBox(height: MbSpacing.s3),
            MbButton(
              label: bytes == null ? l10n.adminBannersPick : _fileName,
              variant: MbButtonVariant.secondary,
              block: true,
              onPressed: _pick,
            ),
            const SizedBox(height: MbSpacing.s1),
            Text(
              _error ?? l10n.adminBannersPickHint,
              style: t.caption.copyWith(
                color: _error == null ? c.inkMuted : c.priceUp,
              ),
            ),
            const SizedBox(height: MbSpacing.s3),
            Wrap(
              spacing: MbSpacing.s2,
              children: [
                ChoiceChip(
                  label: Text(l10n.adminBannersKindAd),
                  selected: _kind == HomeBannerKind.ad,
                  onSelected: (_) => setState(() => _kind = HomeBannerKind.ad),
                ),
                ChoiceChip(
                  label: Text(l10n.adminBannersKindInfo),
                  selected: _kind == HomeBannerKind.info,
                  onSelected: (_) =>
                      setState(() => _kind = HomeBannerKind.info),
                ),
              ],
            ),
            const SizedBox(height: MbSpacing.s3),
            Text(
              l10n.adminBannersShape,
              style: t.caption.copyWith(color: c.inkMuted),
            ),
            Wrap(
              spacing: MbSpacing.s2,
              children: [
                for (final shape in homeBannerRatios)
                  ChoiceChip(
                    label: Text(shape),
                    selected: _shape == shape,
                    onSelected: (_) => setState(() => _shape = shape),
                  ),
              ],
            ),
            const SizedBox(height: MbSpacing.s3),
            MbTextField(controller: _title, label: l10n.adminBannersTitleField),
            const SizedBox(height: MbSpacing.s3),
            MbTextField(
              controller: _link,
              label: l10n.adminBannersLink,
              hint: l10n.adminBannersLinkHint,
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: MbSpacing.s4),
            MbButton(
              label: l10n.adminNoticeSave,
              block: true,
              onPressed: bytes == null
                  ? null
                  : () => Navigator.pop(
                      context,
                      _NewBanner(
                        bytes: bytes,
                        fileName: _fileName,
                        contentType: _contentType,
                        title: _title.text.trim(),
                        kind: _kind,
                        aspectRatio: _shape,
                        link: _link.text.trim().isEmpty
                            ? null
                            : _link.text.trim(),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
