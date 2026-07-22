import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutterapp/core/services/logger_service.dart';
import 'package:flutterapp/firebase_options.dart';

/// Centralizes Firebase startup so `bootstrap()` stays readable.
class FirebaseInitializer {
  const FirebaseInitializer._();

  static Future<void> initialize() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // Firestore offline persistence: cached reads/writes work with no network
    // and sync when connectivity returns. On by default on mobile; enabling
    // explicitly also covers web (IndexedDB).
    try {
      FirebaseFirestore.instance.settings = const Settings(
        persistenceEnabled: true,
        cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
      );
    } catch (e, s) {
      logger.w('Could not set Firestore settings', error: e, stackTrace: s);
    }

    // Crashlytics is not supported on web. Collect only in release builds so we
    // don't pollute the dashboard with dev crashes.
    if (!kIsWeb) {
      await FirebaseCrashlytics.instance
          .setCrashlyticsCollectionEnabled(!kDebugMode);
    }
  }
}
