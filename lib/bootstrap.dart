import 'dart:async';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/app/app.dart';
import 'package:flutterapp/core/services/firebase/firebase_initializer.dart';
import 'package:flutterapp/core/services/firebase/messaging_service.dart';
import 'package:flutterapp/core/services/logger_service.dart';
import 'package:flutterapp/core/services/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Single entry point that initializes everything the app needs *before*
/// `runApp`, wires up global error handling (routed to Crashlytics on mobile),
/// and injects async singletons (like SharedPreferences) into Riverpod.
Future<void> bootstrap() async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      // 1. Firebase: core init + Firestore offline persistence + Crashlytics.
      await FirebaseInitializer.initialize();

      // 2. FCM background handler (mobile only; web uses a service worker).
      if (!kIsWeb) {
        FirebaseMessaging.onBackgroundMessage(
          firebaseMessagingBackgroundHandler,
        );
      }

      // 3. Load async singletons so the app can read them synchronously.
      final prefs = await SharedPreferences.getInstance();

      // 4. Framework errors -> logger (+ Crashlytics on mobile).
      FlutterError.onError = (FlutterErrorDetails details) {
        logger.e('FlutterError',
            error: details.exception, stackTrace: details.stack);
        if (!kIsWeb) {
          FirebaseCrashlytics.instance.recordFlutterFatalError(details);
        }
      };

      // 5. Errors from the platform/engine (outside the Flutter framework).
      WidgetsBinding.instance.platformDispatcher.onError = (error, stack) {
        logger.e('PlatformDispatcher error', error: error, stackTrace: stack);
        if (!kIsWeb) {
          FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        }
        return true;
      };

      runApp(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
          ],
          child: const App(),
        ),
      );
    },
    (Object error, StackTrace stack) {
      // Catches errors thrown outside the Flutter framework (async gaps, etc.).
      logger.e('Uncaught (zone) error', error: error, stackTrace: stack);
      if (!kIsWeb) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      }
    },
  );
}
