import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/locale/app_language.dart';
import '../../../../core/locale/locale_cubit.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/mb_dimens.dart';
import '../../../../core/utils/statuses.dart';
import '../../../../shared/widgets/mb_app_bar.dart';
import '../../../../shared/widgets/mb_button.dart';
import '../../../../shared/widgets/mb_chip_group.dart';
import '../../../../shared/widgets/mb_icon.dart';
import '../../../../shared/widgets/mb_layout.dart';
import '../../../../shared/widgets/mb_select_field.dart';
import '../../../../shared/widgets/mb_state_views.dart';
import '../../../../shared/widgets/mb_text_field.dart';
import '../../domain/entities/onboarding_entities.dart';
import '../cubit/business_profile_cubit.dart';

/// Onboarding step 1: name, business type, state, district, preferred language.
/// When editing, the language is changed from More instead.
class BusinessProfilePage extends StatelessWidget {
  const BusinessProfilePage({super.key, this.editing = false});

  /// Opened from the profile screen: fields are prefilled and the flow
  /// returns there (popping `true`) once categories are saved.
  final bool editing;

  Future<void> _onSaved(
    BuildContext context,
    BusinessProfileState state,
  ) async {
    await context.read<LocaleCubit>().select(state.language);
    if (!context.mounted) return;
    if (!editing) {
      context.push(AppRoutes.selectCategory);
      return;
    }
    final saved = await context.push<bool>(AppRoutes.editCategories);
    if (saved == true && context.mounted) context.pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BusinessProfileCubit>();

    return BlocConsumer<BusinessProfileCubit, BusinessProfileState>(
      listenWhen: (p, n) => p.submitStatus != n.submitStatus,
      listener: (context, state) {
        if (state.submitStatus == SubmitStatus.success) {
          _onSaved(context, state);
        } else if (state.submitStatus == SubmitStatus.failure) {
          showFailureSnackBar(context, state.submitFailure!);
        }
      },
      builder: (context, state) {
        final ready = state.optionsStatus == LoadStatus.ready;
        return Scaffold(
          appBar: MbAppBar(title: l10n.profileTitle),
          body: switch (state.optionsStatus) {
            LoadStatus.initial || LoadStatus.loading => const MbLoadingView(),
            LoadStatus.failure => MbErrorView(
              failure: state.optionsFailure!,
              onRetry: cubit.load,
            ),
            LoadStatus.ready => _Form(
              state: state,
              options: state.options!,
              showLanguage: !editing,
            ),
          },
          bottomNavigationBar: ready
              ? MbFooter(
                  child: MbButton(
                    label: l10n.continueAction,
                    size: MbButtonSize.lg,
                    block: true,
                    isLoading: state.submitStatus == SubmitStatus.submitting,
                    onPressed: state.canSubmit ? cubit.submit : null,
                  ),
                )
              : null,
        );
      },
    );
  }
}

class _Form extends StatelessWidget {
  const _Form({
    required this.state,
    required this.options,
    required this.showLanguage,
  });

  final bool showLanguage;

  final BusinessProfileState state;
  final ProfileOptions options;

  @override
  Widget build(BuildContext context) {
    final c = context.mbColors;
    final t = context.mbText;
    final l10n = context.l10n;
    final cubit = context.read<BusinessProfileCubit>();
    const gap = SizedBox(height: MbSpacing.s4);

    return ListView(
      padding: MbSpacing.screenPadding,
      children: [
        Text(l10n.profileStep, style: t.caption.copyWith(color: c.inkMuted)),
        gap,
        _NameField(state: state),
        gap,
        Text(
          l10n.businessTypeLabel,
          style: t.fieldLabel.copyWith(color: c.ink),
        ),
        const SizedBox(height: MbSpacing.s2),
        MbChipGroup<String>.single(
          semanticLabel: l10n.businessTypeLabel,
          value: state.businessTypeId,
          onChanged: cubit.selectBusinessType,
          options: [
            for (final type in options.businessTypes)
              MbChipOption(value: type.id, label: type.name),
          ],
        ),
        gap,
        MbSelectField<String>(
          label: l10n.stateLabel,
          icon: MbIcons.market,
          hint: l10n.selectPlaceholder,
          value: state.stateCode,
          onChanged: cubit.selectState,
          items: [
            for (final region in options.states)
              MbSelectItem(value: region.code, label: region.name),
          ],
        ),
        gap,
        _DistrictField(state: state),
        if (showLanguage) ...[
          gap,
          MbSelectField<AppLanguage>(
            label: l10n.preferredLanguageLabel,
            icon: MbIcons.language,
            value: state.language,
            onChanged: cubit.selectLanguage,
            helper: l10n.preferredLanguageHelper,
            items: [
              for (final language in AppLanguage.values)
                MbSelectItem(value: language, label: language.nativeName),
            ],
          ),
        ],
      ],
    );
  }
}

class _NameField extends StatefulWidget {
  const _NameField({required this.state});

  final BusinessProfileState state;

  @override
  State<_NameField> createState() => _NameFieldState();
}

class _NameFieldState extends State<_NameField> {
  late final _controller = TextEditingController(
    text: widget.state.displayName,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = widget.state.displayName;
    // "Required" only nags once something was typed and cleared.
    final error = name.isEmpty ? null : widget.state.displayNameError;
    return MbTextField(
      controller: _controller,
      label: l10n.yourNameLabel,
      hint: l10n.yourNameHint,
      icon: MbIcons.user,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.name],
      inputFormatters: [
        LengthLimitingTextInputFormatter(DisplayName.maxLength + 10),
      ],
      error: switch (error) {
        DisplayNameError.length => l10n.nameErrorLength,
        DisplayNameError.characters => l10n.nameErrorCharacters,
        _ => null,
      },
      onChanged: context.read<BusinessProfileCubit>().nameChanged,
    );
  }
}

class _DistrictField extends StatelessWidget {
  const _DistrictField({required this.state});

  final BusinessProfileState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BusinessProfileCubit>();
    final failed = state.districtsStatus == LoadStatus.failure;
    final hint = switch (state.districtsStatus) {
      _ when state.stateCode == null => l10n.selectStateFirst,
      LoadStatus.loading => l10n.loading,
      _ => l10n.selectPlaceholder,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MbSelectField<String>(
          label: l10n.districtLabel,
          hint: hint,
          value: state.districtCode,
          error: failed ? l10n.districtsLoadError : null,
          onChanged: state.districtsStatus == LoadStatus.ready
              ? cubit.selectDistrict
              : null,
          items: [
            for (final district in state.districts)
              MbSelectItem(value: district.code, label: district.name),
          ],
        ),
        if (failed)
          MbTextLink(label: l10n.retry, onPressed: cubit.retryDistricts),
      ],
    );
  }
}
