import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import 'notification_service.dart';

/// Shows a notification that arrives while the app is open, and opens the
/// alerts when one is tapped.
class PushListener extends StatefulWidget {
  const PushListener({
    super.key,
    required this.arrivals,
    required this.taps,
    required this.startedFromNotification,
    required this.onOpen,
    required this.child,
  });

  final Stream<PushNotice> arrivals;
  final Stream<void> taps;
  final Future<bool> Function() startedFromNotification;
  final VoidCallback onOpen;
  final Widget child;

  @override
  State<PushListener> createState() => _PushListenerState();
}

class _PushListenerState extends State<PushListener> {
  StreamSubscription<PushNotice>? _arrivals;
  StreamSubscription<void>? _taps;

  @override
  void initState() {
    super.initState();
    _arrivals = widget.arrivals.listen(_show);
    _taps = widget.taps.listen((_) => widget.onOpen());
    unawaited(_openIfStartedByTap());
  }

  Future<void> _openIfStartedByTap() async {
    if (await widget.startedFromNotification() && mounted) widget.onOpen();
  }

  void _show(PushNotice notice) {
    if (!mounted) return;
    final text = [
      notice.title,
      notice.body,
    ].where((part) => part.isNotEmpty).join('\n');
    if (text.isEmpty) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          duration: const Duration(seconds: 6),
          persist: false,
          action: SnackBarAction(
            label: context.l10n.notificationView,
            onPressed: widget.onOpen,
          ),
        ),
      );
  }

  @override
  void dispose() {
    _arrivals?.cancel();
    _taps?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
