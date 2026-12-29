import 'package:flutter/foundation.dart';

/// Build-time configuration.
///
/// Set the backend address with:
/// `flutter run --dart-define=API_BASE_URL=https://api.example.com`
class AppConfig {
  const AppConfig._();

  static const String _rawBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8080',
  );

  static final String apiBaseUrl = validateBaseUrl(
    _rawBaseUrl,
    requireHttps: kReleaseMode,
  );

  /// Passwords and auth tokens are sent to this address, so release builds
  /// refuse unencrypted HTTP to anything other than the local machine.
  @visibleForTesting
  static String validateBaseUrl(String url, {required bool requireHttps}) {
    final uri = Uri.tryParse(url);
    if (uri == null ||
        uri.host.isEmpty ||
        (uri.scheme != 'https' && uri.scheme != 'http')) {
      throw StateError('API_BASE_URL is not a valid http(s) URL');
    }
    const localHosts = {'localhost', '127.0.0.1', '::1'};
    if (requireHttps &&
        uri.scheme != 'https' &&
        !localHosts.contains(uri.host)) {
      throw StateError('API_BASE_URL must use https in release builds');
    }
    return url.endsWith('/') ? url.substring(0, url.length - 1) : url;
  }
}
