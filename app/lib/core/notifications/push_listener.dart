import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import 'notification_service.dart';

/// Shows a notification that arrives while the app is open, and opens what
/// it is about when one is tapped.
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
  final Stream<String> taps;
  final Future<String?> Function() startedFromNotification;
  final ValueChanged<String> onOpen;
  final Widget child;

  @override
  State<PushListener> createState() => _PushListenerState();
}

class _PushListenerState extends State<PushListener> {
  StreamSubscription<PushNotice>? _arrivals;
  StreamSubscription<String>? _taps;

  @override
  void initState() {
    super.initState();
    _arrivals = widget.arrivals.listen(_show);
    _taps = widget.taps.listen(widget.onOpen);
    unawaited(_openIfStartedByTap());
  }

  Future<void> _openIfStartedByTap() async {
    final location = await widget.startedFromNotification();
    if (location != null && mounted) widget.onOpen(location);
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
            onPressed: () => widget.onOpen(notice.location),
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
