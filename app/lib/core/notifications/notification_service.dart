import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

import '../network/api_call.dart';
import '../../features/notifications/data/notification_prefs_data.dart';
import 'push_location.dart';

import 'package:flutter/foundation.dart';

/// What a notification that arrived while the app was open said, and where
/// it leads.
typedef PushNotice = ({String title, String body, String location});

/// Manages FCM device token registration and incoming notifications.
///
/// Call [initialize] once after sign-in and [dispose] before sign-out.
@lazySingleton
class NotificationService {
  NotificationService(this._deviceDataSource);

  final NotificationDeviceDataSource _deviceDataSource;

  String? _currentToken;
  StreamSubscription<String>? _refreshSub;

  /// False on web and whenever Firebase was not configured at startup.
  bool get _firebaseReady => !kIsWeb && Firebase.apps.isNotEmpty;

  /// Notifications that arrive while the app is open. The phone shows nothing
  /// for these, so the app has to.
  Stream<PushNotice> get arrivals => !_firebaseReady
      ? const Stream.empty()
      : FirebaseMessaging.onMessage
            .where((m) => m.notification != null)
            .map(
              (m) => (
                title: m.notification!.title ?? '',
                body: m.notification!.body ?? '',
                location: pushLocation(m.data),
              ),
            );

  /// Each tap on a notification while the app was in the background, as the
  /// place it leads to.
  Stream<String> get taps => !_firebaseReady
      ? const Stream.empty()
      : FirebaseMessaging.onMessageOpenedApp.map((m) => pushLocation(m.data));

  /// Where to go when a tap on a notification is what started the app;
  /// null when it started some other way.
  Future<String?> startedFromNotification() async {
    if (!_firebaseReady) return null;
    try {
      final message = await FirebaseMessaging.instance.getInitialMessage();
      return message == null ? null : pushLocation(message.data);
    } catch (e) {
      debugPrint('Reading the opening notification failed: $e');
      return null;
    }
  }

  /// Asks for notification permission (once; the OS remembers the answer)
  /// and registers this device. Safe to call again: login, app start with a
  /// saved session, and turning push on all call it.
  Future<void> initialize() async {
    if (!_firebaseReady) {
      debugPrint(
        'Push disabled: Firebase is not configured '
        '(google-services.json / GoogleService-Info.plist missing, or web).',
      );
      return;
    }
    final messaging = FirebaseMessaging.instance;

    // Request permission (required on iOS and web; Android grants by default).
    await messaging.requestPermission(alert: true, badge: true, sound: true);

    final token = await messaging.getToken();
    if (token == null) return;

    _currentToken = token;
    await _registerToken(token);

    // Re-register when FCM rotates the token.
    await _refreshSub?.cancel();
    _refreshSub = messaging.onTokenRefresh.listen((newToken) async {
      _currentToken = newToken;
      await _registerToken(newToken);
    });
  }

  /// Called on logout — removes the token from the server and invalidates it in FCM.
  Future<void> dispose() async {
    final token = _currentToken;
    if (token != null) {
      await runApiCall(() => _deviceDataSource.unregisterToken(token));
    }
    _currentToken = null;
    await _refreshSub?.cancel();
    _refreshSub = null;
    if (!_firebaseReady) return;
    try {
      await FirebaseMessaging.instance.deleteToken();
    } catch (e) {
      // Never block sign-out on FCM.
      debugPrint('FCM deleteToken failed: $e');
    }
  }

  Future<void> _registerToken(String token) async {
    final platform = currentDevicePlatform();
    await runApiCall(() => _deviceDataSource.registerToken(token, platform));
  }
}
