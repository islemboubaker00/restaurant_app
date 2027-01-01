import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/bottom_bars/shell_scaffold.dart';

class RestaurantBottomBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const RestaurantBottomBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) => ShellScaffold(
    navigationShell: navigationShell,
    tabs: const [
      ShellTab('Dashboard', Icons.dashboard_outlined, Icons.dashboard),
      ShellTab('Menu', Icons.menu_book_outlined, Icons.menu_book),
      ShellTab('Search', Icons.search_outlined, Icons.search),
      ShellTab('Profile', Icons.storefront_outlined, Icons.storefront),
    ],
  );
}
