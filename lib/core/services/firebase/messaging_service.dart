import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/services/firebase/firebase_providers.dart';
import 'package:flutterapp/core/services/logger_service.dart';

/// Handles messages that arrive while the app is terminated/background.
///
/// MUST be a top-level or static function annotated with `@pragma('vm:entry-point')`
/// because it runs in a separate background isolate. Keep it lightweight.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // For real work (e.g. updating a local DB), initialize Firebase here first.
  // We keep it minimal; the OS displays the notification automatically.
}

final messagingServiceProvider = Provider<MessagingService>(
  (ref) => MessagingService(ref.watch(firebaseMessagingProvider)),
);

/// Thin wrapper around FCM: permissions, token retrieval, topic subscriptions,
/// and foreground message stream. The UI layer decides how to present messages.
class MessagingService {
  MessagingService(this._messaging);

  final FirebaseMessaging _messaging;

  /// Requests notification permission and returns the device FCM token.
  Future<String?> initialize() async {
    final settings = await _messaging.requestPermission();
    logger.i('FCM permission: ${settings.authorizationStatus}');

    // Show heads-up notifications while the app is in the foreground (iOS).
    await _messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    try {
      // Web requires a VAPID key for tokens; we skip it for now.
      if (kIsWeb) return null;
      final token = await _messaging.getToken();
      logger.i('FCM token: $token');
      return token;
    } catch (e, s) {
      logger.w('FCM getToken failed', error: e, stackTrace: s);
      return null;
    }
  }

  /// Foreground messages — listen from the UI to show an in-app banner/snackbar.
  Stream<RemoteMessage> get onForegroundMessage => FirebaseMessaging.onMessage;

  Future<void> subscribeToTopic(String topic) =>
      _messaging.subscribeToTopic(topic);

  Future<void> unsubscribeFromTopic(String topic) =>
      _messaging.unsubscribeFromTopic(topic);
}
