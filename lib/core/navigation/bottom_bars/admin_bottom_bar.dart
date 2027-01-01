import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/bottom_bars/shell_scaffold.dart';

class AdminBottomBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AdminBottomBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) => ShellScaffold(
    navigationShell: navigationShell,
    tabs: const [
      ShellTab('Requests', Icons.inbox_outlined, Icons.inbox),
      ShellTab('Profile', Icons.person_outline, Icons.person),
    ],
  );
}
