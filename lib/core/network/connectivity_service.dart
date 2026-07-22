import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Streams the device's connectivity changes.
///
/// Note: connectivity only reports whether a network *interface* is active, not
/// whether the internet is truly reachable — but it's a good, cheap signal for
/// showing offline banners and gating retries.
final connectivityProvider = StreamProvider<List<ConnectivityResult>>((ref) {
  return Connectivity().onConnectivityChanged;
});

/// Derived boolean: `true` when at least one non-`none` connection exists.
/// Assumes online until the first reading arrives (avoids a false offline flash).
final isOnlineProvider = Provider<bool>((ref) {
  final connectivity = ref.watch(connectivityProvider);
  return connectivity.maybeWhen(
    data: (results) =>
        results.any((r) => r != ConnectivityResult.none),
    orElse: () => true,
  );
});
