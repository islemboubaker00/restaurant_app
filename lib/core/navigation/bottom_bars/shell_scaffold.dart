import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class ShellTab {
  final String title;
  final IconData icon;
  final IconData activeIcon;

  const ShellTab(this.title, this.icon, this.activeIcon);
}

/// App bar, current tab and bottom bar.
///
/// [tabs] must be in the same order as the router branches.
class ShellScaffold extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  final List<ShellTab> tabs;

  const ShellScaffold({
    super.key,
    required this.navigationShell,
    required this.tabs,
  });

  @override
  Widget build(BuildContext context) {
    final index = navigationShell.currentIndex;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          tabs[index].title,
          style: const TextStyle(
            color: seatlyBrown,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: navigationShell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          color: seatlyWhite,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 15,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          // Large system fonts would push the tabs off small screens.
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1,
            child: SalomonBottomBar(
              currentIndex: index,
              // Tapping the current tab returns to its first page.
              onTap: (tapped) => navigationShell.goBranch(
                tapped,
                initialLocation: tapped == index,
              ),
              selectedItemColor: seatlyOrange,
              unselectedItemColor: Colors.grey.shade600,
              margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
              itemPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              items: [
                for (final tab in tabs)
                  SalomonBottomBarItem(
                    icon: Icon(tab.icon, semanticLabel: tab.title),
                    activeIcon: Icon(tab.activeIcon),
                    title: Text(tab.title),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
