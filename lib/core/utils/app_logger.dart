import 'package:flutter/foundation.dart';

/// Logs in debug builds only. `print` and `debugPrint` also write to the
/// device log in release builds.
///
/// Never pass tokens, passwords or response bodies to this function.
void logDebug(Object? message) {
  if (kDebugMode) {
    debugPrint('$message');
  }
}
