import 'package:flutter/material.dart';
import 'package:flutterapp/core/extensions/context_extensions.dart';

/// Shown while we determine the auth state on cold start (the router redirects
/// away from here as soon as FirebaseAuth reports logged-in / logged-out).
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.flutter_dash, size: 72, color: context.colors.primary),
            const SizedBox(height: 28),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
