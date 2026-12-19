import 'package:flutter/material.dart';

import '../../core/branding/branding.dart';
import '../../core/error/failure.dart';
import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/mb_dimens.dart';
import 'mb_button.dart';
import 'mb_icon.dart';

/// Localised, user-facing text for a [Failure].
String failureMessage(BuildContext context, Failure failure) {
  final l10n = context.l10n;
  return switch (failure) {
    NetworkFailure() => l10n.errorNetwork,
    UnauthorizedFailure() => l10n.errorSession,
    ServerFailure(:final statusCode, :final message) => switch (statusCode) {
      429 => l10n.errorTooManyRequests,
      502 || 503 || 504 => l10n.errorUnavailable,
      final code? when code >= 500 => l10n.errorServer,
      404 => message ?? l10n.errorNotFound,
      400 => message ?? l10n.errorUnexpected,
      _ => message ?? l10n.errorServer,
    },
    LimitReachedFailure(:final message) => message ?? l10n.errorServer,
    _ => l10n.errorUnexpected,
  };
}

class MbLoadingView extends StatelessWidget {
  const MbLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: MbLoader(size: 48, semanticLabel: context.l10n.loading),
    );
  }
}

/// The loader for a section inside a scrolling page: always centred, with room
/// around it, instead of a thin bar at the edge.
class MbSectionLoader extends StatelessWidget {
  const MbSectionLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: MbSpacing.s6),
      child: Center(
        child: MbLoader(size: 40, semanticLabel: context.l10n.loading),
      ),
    );
  }
}

/// Thin progress line shown over cached content while fresh data loads.
/// Keeps its 2px height when idle so content doesn't shift.
class MbRevalidatingBar extends StatelessWidget {
  const MbRevalidatingBar({super.key, required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 2,
      child: active
          ? LinearProgressIndicator(
              minHeight: 2,
              semanticsLabel: context.l10n.loading,
            )
          : null,
    );
  }
}

/// Places [MbRevalidatingBar] over the top edge of [child].
class MbRevalidating extends StatelessWidget {
  const MbRevalidating({super.key, required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: child),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: MbRevalidatingBar(active: active),
        ),
      ],
    );
  }
}

/// Full-area error with a retry action.
class MbErrorView extends StatelessWidget {
  const MbErrorView({super.key, required this.failure, required this.onRetry});

  final Failure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _MessageView(
      icon: MbIcons.info,
      message: failureMessage(context, failure),
      action: MbButton(
        label: context.l10n.retry,
        icon: MbIcons.refresh,
        variant: MbButtonVariant.secondary,
        onPressed: onRetry,
      ),
    );
  }
}

/// A page that does not exist (a mistyped or outdated link).
class MbNotFoundView extends StatelessWidget {
  const MbNotFoundView({super.key, required this.onHome});

  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _MessageView(
      icon: MbIcons.info,
      message: '${l10n.pageNotFoundTitle}\n${l10n.pageNotFoundBody}',
      action: MbButton(
        label: l10n.goHome,
        icon: MbIcons.home,
        variant: MbButtonVariant.secondary,
        onPressed: onHome,
      ),
    );
  }
}

class MbEmptyView extends StatelessWidget {
  const MbEmptyView({
    super.key,
    required this.message,
    this.onRetry,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
  });

  final String message;

  /// Shows a "Retry" button. Use [onAction] instead when the empty state has
  /// something better to offer than trying again.
  final VoidCallback? onRetry;

  /// A button that moves the user on, e.g. "Add to watchlist". Replaces
  /// the Retry button when set.
  final String? actionLabel;
  final MbIcons? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final Widget? action;
    if (onAction != null && actionLabel != null) {
      action = MbButton(
        label: actionLabel!,
        icon: actionIcon,
        onPressed: onAction,
      );
    } else if (onRetry != null) {
      action = MbButton(
        label: context.l10n.retry,
        icon: MbIcons.refresh,
        variant: MbButtonVariant.secondary,
        onPressed: onRetry,
      );
    } else {
      action = null;
    }
    return _MessageView(icon: MbIcons.info, message: message, action: action);
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({required this.icon, required this.message, this.action});

  final MbIcons icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final c = context.mbColors;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(MbSpacing.s6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MbIcon(icon, color: c.inkMuted),
            const SizedBox(height: MbSpacing.s3),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.mbText.body.copyWith(color: c.inkMuted),
            ),
            if (action != null) ...[
              const SizedBox(height: MbSpacing.s4),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Shows [failure] as a snackbar (for errors after a user action).
void showFailureSnackBar(BuildContext context, Failure failure) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(failureMessage(context, failure))));
}
