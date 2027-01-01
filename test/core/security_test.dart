import 'package:flutter_test/flutter_test.dart';
import 'package:reestaurant_app/core/config/app_config.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';

void main() {
  group('validateBaseUrl', () {
    test('rejects remote http when https is required', () {
      expect(
        () => AppConfig.validateBaseUrl(
          'http://api.example.com',
          requireHttps: true,
        ),
        throwsStateError,
      );
    });

    test('accepts https, localhost, and http in development', () {
      expect(
        AppConfig.validateBaseUrl('https://a.example/', requireHttps: true),
        'https://a.example',
      );
      expect(
        AppConfig.validateBaseUrl('http://localhost:8080', requireHttps: true),
        'http://localhost:8080',
      );
      expect(
        AppConfig.validateBaseUrl('http://10.0.2.2:8080', requireHttps: false),
        'http://10.0.2.2:8080',
      );
    });

    test('rejects invalid URLs', () {
      expect(
        () => AppConfig.validateBaseUrl('localhost:8080', requireHttps: false),
        throwsStateError,
      );
    });
  });

  test('protected locations include nested routes only', () {
    expect(isProtectedLocation('/profile'), isTrue);
    expect(isProtectedLocation('/profile/reservation/3'), isTrue);
    expect(isProtectedLocation('/home/restaurant/3/order'), isTrue);
    expect(isProtectedLocation('/home/restaurant/3/reserve'), isTrue);
    expect(isProtectedLocation('/partner/menu'), isTrue);
    expect(isProtectedLocation('/home/restaurant/3'), isFalse);
    expect(isProtectedLocation('/home'), isFalse);
    expect(isProtectedLocation('/login'), isFalse);
  });
}
