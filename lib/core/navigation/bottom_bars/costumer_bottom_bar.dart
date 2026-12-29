import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/costumer_screens/costumer_favorites_screen.dart';
import 'package:reestaurant_app/features/dashboard/presentation/screens/costumer_screens/costumer_search_screen.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import '../../../features/dashboard/presentation/screens/costumer_screens/costumer_home_screen.dart';
import '../../../features/dashboard/presentation/screens/costumer_screens/costumer_profile_screen.dart';

class SeatlyBottomBar extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const SeatlyBottomBar({super.key, required this.navigationShell});

  @override
  State<SeatlyBottomBar> createState() => _SeatlyBottomBarState();
}

class _SeatlyBottomBarState extends State<SeatlyBottomBar> {
  static const Color seatlyBrown = Color(0xFF491305);
  static const Color seatlyOrange = Color(0xFFFF7900);
  static const Color seatlyCream = Color(0xFFFFF8F3);

  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const CostumerHomeScreen(),
    const CostumerFavoritesScreen(),
    const CostumerSearchScreen(),
    const CostumerProfileScreen(),
  ];

  final List<String> _titles = ['Discover', 'Favorites', 'Search', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: seatlyCream,

      appBar: AppBar(
        backgroundColor: seatlyCream,
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: false,
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(
            color: seatlyBrown,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.shopping_cart_rounded, color: seatlyBrown),
            ),
          ),
        ],
      ),

      body: _pages[_selectedIndex],

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 15,
              offset: const Offset(0, -3),
            ),
          ],
        ),

        child: SafeArea(
          child: SalomonBottomBar(
            currentIndex: _selectedIndex,

            onTap: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },

            selectedItemColor: seatlyBrown,
            unselectedItemColor: Colors.grey.shade500,

            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),

            itemPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),

            items: [
              // Home
              SalomonBottomBarItem(
                icon: const Icon(Icons.home_outlined),
                activeIcon: const Icon(Icons.home_rounded),
                title: const Text('Home'),
                selectedColor: seatlyBrown,
              ),

              // Favorites
              SalomonBottomBarItem(
                icon: const Icon(Icons.favorite_border),
                activeIcon: const Icon(Icons.favorite),
                title: const Text('Favorites'),
                selectedColor: seatlyOrange,
              ),

              // Explore
              SalomonBottomBarItem(
                icon: const Icon(Icons.explore_outlined),
                activeIcon: const Icon(Icons.search),
                title: const Text('Search'),
                selectedColor: seatlyBrown,
              ),

              // Profile
              SalomonBottomBarItem(
                icon: const Icon(Icons.person_outline),
                activeIcon: const Icon(Icons.person),
                title: const Text('Profile'),
                selectedColor: seatlyOrange,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
