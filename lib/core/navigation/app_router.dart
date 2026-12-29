import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/bottom_bars/costumer_bottom_bar.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/costumer_screens/costumer_favorites_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/costumer_screens/costumer_profile_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/costumer_screens/costumer_search_screen.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_entity.dart';
import 'package:reestaurant_app/features/order/presentation/screens/order_screen.dart';
import 'package:reestaurant_app/features/reservation/presentation/screens/costumer_screens/reservation_screen.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/presentation/screens/costumer_screens/restaurant_screen.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/screens/costumer_screens/restaurant_request_formular_screen.dart';

import '../../features/auth/domain/entities/role.dart';
import '../../features/dashboard/presentation/screens/costumer_screens/costumer_home_screen.dart';

const _protectedRoutes = [
  '/profile',
  '/favorites',
  '/home/restaurantDetails/createReservation',
  '/home/restaurantDetails/createOrder',
];

/// Whether [location], or a parent of it, requires a logged-in user.
bool isProtectedLocation(String location) => _protectedRoutes.any(
  (route) => location == route || location.startsWith('$route/'),
);

final appRouterProvider = Provider<GoRouter>((ref) {
  // Re-run the redirect whenever the user logs in or out.
  final authChanges = ValueNotifier<int>(0);
  ref.listen(authProvider, (_, _) => authChanges.value++);
  ref.onDispose(authChanges.dispose);

  return GoRouter(
    initialLocation: '/home',
    refreshListenable: authChanges,
    redirect: ((context, state) {
      final role = ref.read(authProvider).asData?.value?.role ?? Role.GUEST;
      if (role == Role.GUEST && isProtectedLocation(state.matchedLocation)) {
        return '/login';
      }
      return null;
    }),
    routes: <RouteBase>[
      GoRoute(
        path: '/login',
        name: 'login',
        builder: ((context, state) => const SignInScreen()),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return SeatlyBottomBar(navigationShell: navigationShell);
        },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const CostumerHomeScreen(),
                routes: [
                  GoRoute(
                    path: 'restaurantDetails',
                    name: 'restaurantDetails',
                    builder: (context, state) {
                      final restaurant = state.extra as Restaurant;
                      return RestaurantScreen(restaurant: restaurant);
                    },
                    routes: [
                      GoRoute(
                        path: 'createReservation',
                        name: 'createReservation',
                        builder: (context, state) {
                          return SignInScreen();
                        },
                      ),
                      GoRoute(
                        path: 'createOrder',
                        name: 'createOrder',
                        builder: (context, state) {
                          return SignInScreen();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) => const CostumerProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'restaurantRequest',
                    name: 'restaurantRequest',
                    builder: (context, state) =>
                        const RestaurantRequestFormularScreen(),
                  ),
                  GoRoute(
                    path: 'userReservation/:id',
                    name: 'userReservationDetails',
                    builder: (context, state) {
                      final id = int.parse(state.pathParameters['id']!);
                      return UserReservationScreen(id: id);
                    },
                  ),
                  GoRoute(
                    path: 'userOrder',
                    name: 'userOrder',
                    builder: (context, state) {
                      final order = state.extra as OrderEntity;
                      return OrderScreen(order: order);
                    },
                    routes: [],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                redirect: (context, state) {
                  return '/login';
                },
                path: '/favorites',
                name: 'favorites',
                builder: (context, state) => const CostumerFavoritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                name: 'search',
                builder: (context, state) => const CostumerSearchScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
