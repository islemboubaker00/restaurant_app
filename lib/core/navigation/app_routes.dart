import 'package:reestaurant_app/features/auth/domain/entities/role.dart';

/// Every path in the app, so screens never build them by hand.
class AppRoutes {
  const AppRoutes._();

  static const login = '/login';
  static const signup = '/signup';

  // Customer tabs
  static const home = '/home';
  static const favorites = '/favorites';
  static const search = '/search';
  static const profile = '/profile';
  static const restaurantRequest = '/profile/restaurantRequest';

  // Restaurant owner tabs
  static const partner = '/partner';
  static const partnerMenu = '/partner/menu';
  static const partnerSearch = '/partner/search';
  static const partnerProfile = '/partner/profile';

  // Admin tabs
  static const admin = '/admin';
  static const adminProfile = '/admin/profile';

  /// [tab] is the tab the restaurant is opened from, so that "back" returns
  /// to it.
  static String restaurant(String tab, int id) => '$tab/restaurant/$id';
  static String reservation(String tab, int id) => '$tab/reservation/$id';
  static String order(String tab, int id) => '$tab/order/$id';

  static String homeFor(Role role) => switch (role) {
    Role.RESTAURANT => partner,
    Role.ADMIN => admin,
    _ => home,
  };
}

/// Whether [location] is [route] or a page inside it.
bool isWithin(String location, String route) =>
    location == route || location.startsWith('$route/');

/// Whether [location] requires a logged-in user.
bool isProtectedLocation(String location) {
  return isWithin(location, AppRoutes.profile) ||
      isWithin(location, AppRoutes.favorites) ||
      isWithin(location, AppRoutes.partner) ||
      isWithin(location, AppRoutes.admin) ||
      RegExp(r'/restaurant/[^/]+/(reserve|order)$').hasMatch(location);
}

/// Where to send the user instead of [uri], or null to let them through.
String? redirectFor(Uri uri, Role role) {
  final location = uri.path;
  final isAuthPage =
      location == AppRoutes.login || location == AppRoutes.signup;

  if (role == Role.GUEST) {
    if (!isProtectedLocation(location)) return null;
    return Uri(
      path: AppRoutes.login,
      queryParameters: {'from': uri.toString()},
    ).toString();
  }

  final home = AppRoutes.homeFor(role);
  if (isAuthPage) {
    // Continue to the page that asked for the login.
    final from = uri.queryParameters['from'];
    return from != null && from.startsWith('/') ? from : home;
  }

  // Customers, restaurant owners and admins each have their own area.
  final inPartnerArea = isWithin(location, AppRoutes.partner);
  final inAdminArea = isWithin(location, AppRoutes.admin);
  final isAllowed = switch (role) {
    Role.RESTAURANT => inPartnerArea,
    Role.ADMIN => inAdminArea,
    _ => !inPartnerArea && !inAdminArea,
  };
  return isAllowed ? null : home;
}
