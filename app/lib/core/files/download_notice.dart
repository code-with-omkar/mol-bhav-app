import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart' show Color;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:open_filex/open_filex.dart';

/// Tells the user, in the notification shade, that a file finished
/// downloading. Tapping it opens the file. Android only: elsewhere the system
/// already shows its own download feedback, and failing to notify never
/// affects the download.
class DownloadNotice {
  DownloadNotice._();

  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _ready = false;
  static int _nextId = 1000;

  static Future<void> _init() async {
    if (_ready) return;
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_molbhav'),
      ),
      onDidReceiveNotificationResponse: (response) {
        final path = response.payload;
        if (path != null && path.isNotEmpty) OpenFilex.open(path);
      },
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    _ready = true;
  }

  /// Shows "[title] / [body]"; [path] is what a tap opens.
  static Future<void> show({
    required String title,
    required String body,
    required String path,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _init();
      await _plugin.show(
        id: _nextId++,
        title: title,
        body: body,
        payload: path,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'downloads',
            'Downloads',
            channelDescription: 'Reports and files saved to this phone',
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
            // Coloured logo beside the text, brand green behind the sprout.
            largeIcon: DrawableResourceAndroidBitmap('ic_notification_large'),
            color: Color(0xFF1F6F4A),
          ),
        ),
      );
    } catch (e) {
      debugPrint('Download notification failed: $e');
    }
  }
}
