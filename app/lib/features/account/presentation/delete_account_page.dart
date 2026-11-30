import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/mb_dimens.dart';
import '../../../shared/widgets/mb_app_bar.dart';
import '../../../shared/widgets/mb_button.dart';
import '../../../shared/widgets/mb_state_views.dart';
import '../../../shared/widgets/mb_text_field.dart';
import 'delete_account_cubit.dart';

/// Says what will be removed, asks for the password, and asks once more
/// before deleting: it cannot be undone.
class DeleteAccountPage extends StatefulWidget {
  const DeleteAccountPage({super.key});

  @override
  State<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends State<DeleteAccountPage> {
  final _password = TextEditingController();
  bool _passwordMissing = false;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final cubit = context.read<DeleteAccountCubit>();
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);

    final missing = cubit.hasPassword && _password.text.isEmpty;
    setState(() => _passwordMissing = missing);
    if (missing) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteAccountConfirmTitle),
        content: Text(l10n.deleteAccountConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          TextButton(
            key: const ValueKey('delete-confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.deleteAccountAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final failure = await cubit.submit(_password.text);
    if (failure == null) {
      // The cubit has signed out and the router is going to Login; the root
      // messenger still shows this.
      messenger.showSnackBar(SnackBar(content: Text(l10n.deleteAccountDone)));
      return;
    }
    if (!mounted) return;
    messenger.showSnackBar(
      SnackBar(content: Text(failureMessage(context, failure))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<DeleteAccountCubit>();
    return Scaffold(
      appBar: MbAppBar(title: l10n.deleteAccountTitle),
      body: ListView(
        padding: MbSpacing.screenPadding,
        children: [
          Text(
            l10n.deleteAccountWarning,
            style: context.mbText.body.copyWith(color: context.mbColors.ink),
          ),
          const SizedBox(height: MbSpacing.s4),
          if (cubit.hasPassword) ...[
            MbTextField(
              key: const ValueKey('delete-password'),
              controller: _password,
              label: l10n.currentPasswordLabel,
              obscureText: true,
              autofillHints: const [AutofillHints.password],
              error: _passwordMissing ? l10n.currentPasswordRequired : null,
            ),
            const SizedBox(height: MbSpacing.s4),
          ],
          BlocBuilder<DeleteAccountCubit, bool>(
            builder: (context, submitting) => MbButton(
              label: l10n.deleteAccountAction,
              block: true,
              isLoading: submitting,
              onPressed: submitting ? null : _submit,
            ),
          ),
        ],
      ),
    );
  }
}
