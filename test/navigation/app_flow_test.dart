import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reestaurant_app/core/navigation/app_router.dart';
import 'package:reestaurant_app/features/auth/domain/entities/role.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_status.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';
import 'package:reestaurant_app/main.dart';

import '../helpers/fakes.dart';

late ProviderContainer container;

Future<void> openApp(
  WidgetTester tester,
  FakeBackend backend, {
  Map<String, Object> preferences = const {},
}) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  container = await backend.container(preferences: preferences);
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const MyApp()),
  );
  await tester.pumpAndSettle();
}

String get location =>
    container.read(appRouterProvider).routeInformationProvider.value.uri.path;

Future<void> go(WidgetTester tester, String path) async {
  container.read(appRouterProvider).go(path);
  await tester.pumpAndSettle();
}

Future<void> signIn(
  WidgetTester tester, {
  String password = 'correct-password',
}) async {
  final fields = find.byType(TextFormField);
  await tester.enterText(fields.at(0), 'sami@example.com');
  await tester.enterText(fields.at(1), password);
  await tester.tap(find.widgetWithText(ElevatedButton, 'Sign in'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('guest tapping Profile logs in and lands on Profile', (
    tester,
  ) async {
    final backend = FakeBackend();
    await openApp(tester, backend);
    expect(find.text('Bella Napoli'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(location, '/login');

    await signIn(tester);
    expect(backend.auth.email, 'sami@example.com');
    expect(backend.auth.password, 'correct-password');
    expect(location, '/profile');
    expect(find.text('sami@example.com'), findsOneWidget);
  });

  testWidgets('wrong password stays on login with a clear message', (
    tester,
  ) async {
    await openApp(tester, FakeBackend());
    await go(tester, '/profile');
    await signIn(tester, password: 'wrong');
    expect(location, '/login');
    expect(find.textContaining('Sign in failed'), findsOneWidget);
  });

  testWidgets('signing up returns to login, not into the app', (tester) async {
    await openApp(tester, FakeBackend());
    await go(tester, '/signup?from=/profile');
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Sami');
    await tester.enterText(fields.at(1), 'sami@example.com');
    await tester.enterText(fields.at(2), '20000000');
    await tester.enterText(fields.at(3), 'correct-password');
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Sign up'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign up'));
    await tester.pumpAndSettle();
    expect(location, '/login');

    await signIn(tester);
    expect(location, '/profile');
  });

  testWidgets('booking as a guest continues to the form after login', (
    tester,
  ) async {
    await openApp(tester, FakeBackend());
    await tester.tap(find.text('Bella Napoli'));
    await tester.pumpAndSettle();
    expect(location, '/home/restaurant/1');

    await tester.tap(find.text('Book a table'));
    await tester.pumpAndSettle();
    expect(location, '/login');

    await signIn(tester);
    expect(location, '/home/restaurant/1/reserve');

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(location, '/home/restaurant/1');
  });

  testWidgets('logging out leaves the protected page', (tester) async {
    final backend = FakeBackend()..storage.token = 'token';
    await openApp(tester, backend, preferences: {'rememberMe': true});
    await go(tester, '/profile');
    expect(location, '/profile');

    await tester.tap(find.byTooltip('Log out'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Log out'));
    await tester.pumpAndSettle();
    expect(location, '/login');
    expect(backend.storage.token, isNull);
  });

  testWidgets('session is not restored without "Remember me"', (tester) async {
    final backend = FakeBackend()..storage.token = 'token';
    await openApp(tester, backend, preferences: {'rememberMe': false});
    await go(tester, '/profile');
    expect(location, '/login');
    expect(backend.storage.token, isNull);
  });

  testWidgets('restaurant owners and customers have separate areas', (
    tester,
  ) async {
    await openApp(tester, FakeBackend(role: Role.RESTAURANT));
    await go(tester, '/login');
    await signIn(tester);
    expect(location, '/partner');
    await go(tester, '/home');
    expect(location, '/partner');
  });

  testWidgets('customers cannot open the restaurant area', (tester) async {
    await openApp(tester, FakeBackend());
    await go(tester, '/login');
    await signIn(tester);
    expect(location, '/home');
    await go(tester, '/partner/menu');
    expect(location, '/home');
  });

  testWidgets('customer can order food', (tester) async {
    final backend = FakeBackend()..storage.token = 'token';
    await openApp(tester, backend, preferences: {'rememberMe': true});
    await go(tester, '/home/restaurant/1/order');

    await tester.tap(find.byTooltip('Add one').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add one').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Order 2 items - 36.00 TND'));
    await tester.pumpAndSettle();

    expect(backend.orders.createdItems!.single.menuItemId, 11);
    expect(backend.orders.createdItems!.single.quantity, 2);
    expect(location, '/profile');
  });

  testWidgets('favorites are saved and listed', (tester) async {
    final backend = FakeBackend()..storage.token = 'token';
    await openApp(tester, backend, preferences: {'rememberMe': true});
    await tester.tap(find.byTooltip('Add to favorites').first);
    await tester.pumpAndSettle();
    await go(tester, '/favorites');
    expect(find.text('Bella Napoli'), findsOneWidget);
    expect(find.text('Burger Corner'), findsNothing);
  });

  testWidgets('search filters restaurants', (tester) async {
    await openApp(tester, FakeBackend());
    await go(tester, '/search');
    await tester.enterText(find.byType(TextField), 'sousse');
    await tester.pumpAndSettle();
    expect(find.text('Burger Corner'), findsOneWidget);
    expect(find.text('Bella Napoli'), findsNothing);
  });

  testWidgets('owner accepts a reservation', (tester) async {
    final backend = FakeBackend(role: Role.RESTAURANT)..storage.token = 'token';
    await openApp(tester, backend, preferences: {'rememberMe': true});
    await tester.tap(find.text('Reservation #5'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Accept'));
    await tester.pumpAndSettle();
    expect(backend.reservations.statuses, [ReservationStatus.ACCEPTED]);
    expect(find.text('Accepted'), findsOneWidget);
  });

  testWidgets('owner deletes a menu item', (tester) async {
    final backend = FakeBackend(role: Role.RESTAURANT)..storage.token = 'token';
    await openApp(tester, backend, preferences: {'rememberMe': true});
    await go(tester, '/partner/menu');
    await tester.tap(find.text('Pizzas'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Delete').first);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(backend.menuRepository.deletedItems, [11]);
    expect(find.text('"Margherita" was deleted'), findsOneWidget);
  });

  const accepted = 'Your request is accepted!';

  testWidgets('accepted while the app is open: banner, login, owner area', (
    tester,
  ) async {
    final backend = FakeBackend()..storage.token = 'token';
    backend.auth.user = applicant(accepted: false);
    await openApp(tester, backend, preferences: {'rememberMe': true});
    await go(tester, '/profile');

    // Still pending: nothing happens.
    await tester.pump(const Duration(seconds: 21));
    await tester.pumpAndSettle();
    expect(location, '/profile');

    backend.auth.user = applicant(accepted: true);
    await tester.pump(const Duration(seconds: 21));
    await tester.pumpAndSettle();
    expect(location, '/login');
    expect(find.text(accepted), findsOneWidget);
    expect(backend.storage.token, isNull);

    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Sign in'));
    await signIn(tester);
    expect(location, '/partner');

    // The banner is shown only once.
    await tester.tap(find.byIcon(Icons.storefront_outlined).last);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Log out'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Log out'));
    await tester.pumpAndSettle();
    expect(location, '/login');
    expect(find.text(accepted), findsNothing);
  });

  testWidgets('accepted while on a page above the bottom bar', (tester) async {
    final backend = FakeBackend()..storage.token = 'token';
    backend.auth.user = applicant(accepted: false);
    await openApp(tester, backend, preferences: {'rememberMe': true});
    await go(tester, '/home/restaurant/1');
    backend.auth.user = applicant(accepted: true);
    await tester.pump(const Duration(seconds: 21));
    await tester.pumpAndSettle();
    expect(location, '/login');
    expect(find.text(accepted), findsOneWidget);
  });

  testWidgets('accepted while the app was closed', (tester) async {
    final backend = FakeBackend()..storage.token = 'token';
    backend.auth.user = applicant(accepted: true);
    await openApp(
      tester,
      backend,
      preferences: {'rememberMe': true, 'requestPending': true},
    );
    expect(location, '/login');
    expect(find.text(accepted), findsOneWidget);
    expect(backend.storage.token, isNull);
  });

  testWidgets('an owner who was accepted before stays logged in', (
    tester,
  ) async {
    final backend = FakeBackend()..storage.token = 'token';
    backend.auth.user = applicant(accepted: true);
    await openApp(tester, backend, preferences: {'rememberMe': true});
    expect(location, '/partner');
  });

  testWidgets('no request: the server is not asked again', (tester) async {
    final backend = FakeBackend()..storage.token = 'token';
    await openApp(tester, backend, preferences: {'rememberMe': true});
    final calls = backend.auth.currentUserCalls;
    await tester.pump(const Duration(minutes: 2));
    expect(backend.auth.currentUserCalls, calls);
  });

  testWidgets('admin has their own area and accepts a request', (tester) async {
    final backend = FakeBackend(role: Role.ADMIN);
    await openApp(tester, backend);
    await go(tester, '/admin');
    expect(location, '/login');
    await signIn(tester);
    expect(location, '/admin');
    await go(tester, '/home');
    expect(location, '/admin');
    await go(tester, '/partner');
    expect(location, '/admin');
    expect(find.text('Chez Sami'), findsOneWidget);

    await tester.ensureVisible(find.text('Accept'));
    await tester.tap(find.text('Accept'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Accept request'));
    await tester.pumpAndSettle();
    expect(backend.requests.statuses, [RestaurantRequestStatus.APPROVED]);
    expect(find.text('No pending requests'), findsOneWidget);
  });

  testWidgets('admin rejects a request, and sees when it fails', (
    tester,
  ) async {
    final backend = FakeBackend(role: Role.ADMIN)..storage.token = 'token';
    backend.requests.works = false;
    await openApp(tester, backend, preferences: {'rememberMe': true});

    Future<void> reject() async {
      await tester.ensureVisible(find.text('Reject'));
      await tester.tap(find.text('Reject'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reject request'));
      await tester.pumpAndSettle();
    }

    await reject();
    expect(find.textContaining('This did not work'), findsOneWidget);
    expect(find.text('Chez Sami'), findsOneWidget);

    backend.requests.works = true;
    ScaffoldMessenger.of(
      tester.element(find.text('Chez Sami')),
    ).removeCurrentSnackBar();
    await tester.pumpAndSettle();
    await reject();
    expect(backend.requests.statuses, [RestaurantRequestStatus.REJECTED]);
  });

  testWidgets('customers and owners cannot open the admin area', (
    tester,
  ) async {
    for (final role in [Role.CUSTOMER, Role.RESTAURANT]) {
      final backend = FakeBackend(role: role)..storage.token = 'token';
      await openApp(tester, backend, preferences: {'rememberMe': true});
      await go(tester, '/admin');
      expect(location, role == Role.CUSTOMER ? '/home' : '/partner');
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('every page fits a small phone with large text', (tester) async {
    final problems = <String, Object>{};
    for (final role in [Role.CUSTOMER, Role.RESTAURANT, Role.ADMIN]) {
      final backend = FakeBackend(role: role)..storage.token = 'token';
      await openApp(tester, backend, preferences: {'rememberMe': true});
      tester.view.physicalSize = const Size(320, 568);
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final paths = role == Role.CUSTOMER
          ? [
              '/home',
              '/favorites',
              '/search',
              '/profile',
              '/profile/restaurantRequest',
              '/profile/reservation/5',
              '/profile/order/9',
              '/home/restaurant/1',
              '/home/restaurant/1/reserve',
              '/home/restaurant/1/order',
              '/not-a-page',
            ]
          : role == Role.ADMIN
          ? ['/admin', '/admin/profile']
          : [
              '/partner',
              '/partner/menu',
              '/partner/search',
              '/partner/profile',
              '/partner/order/9',
            ];
      for (final path in paths) {
        await go(tester, path);
        final error = tester.takeException();
        if (error != null) problems[path] = error;
      }
      await tester.pumpWidget(const SizedBox());
    }
    expect(problems, isEmpty);
  });
}
