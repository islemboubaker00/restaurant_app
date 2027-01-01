import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/navigation/bottom_bars/admin_bottom_bar.dart';
import 'package:reestaurant_app/core/navigation/bottom_bars/costumer_bottom_bar.dart';
import 'package:reestaurant_app/core/navigation/bottom_bars/restaurant_bottom_bar.dart';
import 'package:reestaurant_app/features/auth/domain/entities/role.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:reestaurant_app/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/order_summary.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/reservation_summary.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/admin_screens/admin_profile_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/costumer_screens/costumer_favorites_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/costumer_screens/costumer_home_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/costumer_screens/costumer_profile_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/costumer_screens/costumer_search_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/restaurant_screens/restaurant_home_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/restaurant_screens/restaurant_profile_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/restaurant_screens/restaurant_search_screen.dart';
import 'package:reestaurant_app/features/menu/presentation/screens/restaurant_screens/create_menu_screen.dart';
import 'package:reestaurant_app/features/order/presentation/screens/create_order_screen.dart';
import 'package:reestaurant_app/features/order/presentation/screens/order_screen.dart';
import 'package:reestaurant_app/features/reservation/presentation/screens/costumer_screens/create_reservation_screen.dart';
import 'package:reestaurant_app/features/reservation/presentation/screens/costumer_screens/reservation_screen.dart';
import 'package:reestaurant_app/features/restaurant/presentation/screens/costumer_screens/restaurant_screen.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/providers/restaurant_request_provider.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/screens/admin_screens/restaurant_requests_screen.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/screens/costumer_screens/restaurant_request_formular_screen.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final rootKey = GlobalKey<NavigatorState>();

  // Re-run the redirect whenever the user logs in or out.
  final authChanges = ValueNotifier<int>(0);
  ref.listen(authProvider, (_, _) => authChanges.value++);
  ref.onDispose(authChanges.dispose);

  int idOf(GoRouterState state) =>
      int.tryParse(state.pathParameters['id'] ?? '') ?? -1;

  // Detail pages open above the bottom bar, but stay nested in the tab they
  // were opened from.
  GoRoute restaurantRoute() => GoRoute(
    parentNavigatorKey: rootKey,
    path: 'restaurant/:id',
    builder: (_, state) => RestaurantScreen(restaurantId: idOf(state)),
    routes: [
      GoRoute(
        parentNavigatorKey: rootKey,
        path: 'reserve',
        builder: (_, state) =>
            CreateReservationScreen(restaurantId: idOf(state)),
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: 'order',
        builder: (_, state) => CreateOrderScreen(restaurantId: idOf(state)),
      ),
    ],
  );

  List<GoRoute> summaryRoutes() => [
    GoRoute(
      parentNavigatorKey: rootKey,
      path: 'reservation/:id',
      builder: (_, state) => UserReservationScreen(
        id: idOf(state),
        summary: switch (state.extra) {
          final ReservationSummary summary => summary,
          _ => null,
        },
      ),
    ),
    GoRoute(
      parentNavigatorKey: rootKey,
      path: 'order/:id',
      builder: (_, state) => OrderScreen(
        id: idOf(state),
        summary: switch (state.extra) {
          final OrderSummary summary => summary,
          _ => null,
        },
      ),
    ),
  ];

  StatefulShellBranch tab(
    String path,
    Widget screen, [
    List<RouteBase> routes = const [],
  ]) => StatefulShellBranch(
    routes: [GoRoute(path: path, builder: (_, _) => screen, routes: routes)],
  );

  final router = GoRouter(
    navigatorKey: rootKey,
    initialLocation: AppRoutes.home,
    refreshListenable: authChanges,
    redirect: (context, state) => redirectFor(
      state.uri,
      ref.read(authProvider).value?.role ?? Role.GUEST,
    ),
    errorBuilder: (context, state) => Scaffold(
      body: StateMessage(
        icon: Icons.explore_off_outlined,
        title: 'Page not found',
        message: 'This page does not exist or has moved.',
        actionLabel: 'Go home',
        onAction: () => context.go(AppRoutes.home),
      ),
    ),
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (_, state) =>
            SignInScreen(from: state.uri.queryParameters['from']),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (_, state) =>
            SignUpScreen(from: state.uri.queryParameters['from']),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => SeatlyBottomBar(navigationShell: shell),
        branches: [
          tab(AppRoutes.home, const CostumerHomeScreen(), [restaurantRoute()]),
          tab(AppRoutes.favorites, const CostumerFavoritesScreen(), [
            restaurantRoute(),
          ]),
          tab(AppRoutes.search, const CostumerSearchScreen(), [
            restaurantRoute(),
          ]),
          tab(AppRoutes.profile, const CostumerProfileScreen(), [
            GoRoute(
              parentNavigatorKey: rootKey,
              path: 'restaurantRequest',
              builder: (_, _) => const RestaurantRequestFormularScreen(),
            ),
            ...summaryRoutes(),
          ]),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => RestaurantBottomBar(navigationShell: shell),
        branches: [
          tab(AppRoutes.partner, const RestaurantHomeScreen(), summaryRoutes()),
          tab(AppRoutes.partnerMenu, const CreateMenuScreen()),
          tab(
            AppRoutes.partnerSearch,
            const RestaurantSearchScreen(),
            summaryRoutes(),
          ),
          tab(AppRoutes.partnerProfile, const RestaurantProfileScreen()),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AdminBottomBar(navigationShell: shell),
        branches: [
          tab(AppRoutes.admin, const RestaurantRequestsScreen()),
          tab(AppRoutes.adminProfile, const AdminProfileScreen()),
        ],
      ),
    ],
  );
  // The request was accepted: open the sign in page, which shows the banner.
  ref.listen(requestAcceptedProvider, (_, accepted) {
    if (accepted) router.go(AppRoutes.login);
  });
  ref.onDispose(router.dispose);
  return router;
});
