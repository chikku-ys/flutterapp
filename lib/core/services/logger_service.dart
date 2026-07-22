import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

/// A single shared [Logger] instance.
///
/// Exposed both as a top-level value (for use in `bootstrap()` error handlers,
/// where there is no `ref`) and as a Riverpod provider (for use inside the
/// widget/provider tree). In release builds only warnings and above are logged.
final Logger logger = Logger(
  level: kReleaseMode ? Level.warning : Level.debug,
  printer: PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 6,
    lineLength: 90,
    colors: true,
    printEmojis: true,
  ),
);

final loggerProvider = Provider<Logger>((ref) => logger);
