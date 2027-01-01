import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/bottom_bars/shell_scaffold.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';

class SeatlyBottomBar extends ConsumerStatefulWidget {
  final StatefulNavigationShell navigationShell;

  const SeatlyBottomBar({super.key, required this.navigationShell});

  @override
  ConsumerState<SeatlyBottomBar> createState() => _SeatlyBottomBarState();
}

class _SeatlyBottomBarState extends ConsumerState<SeatlyBottomBar> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    // Every 20 seconds, ask the server if the request was accepted.
    _timer = Timer.periodic(
      const Duration(seconds: 20),
      (_) => _checkRequest(),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _checkRequest() {
    final request = ref.read(authProvider).value?.restaurantRequest;
    // Nothing to wait for: don't call the server.
    if (request?.status != RestaurantRequestStatus.PENDING) return;
    ref.read(authProvider.notifier).checkRestaurantRequest();
  }

  @override
  Widget build(BuildContext context) => ShellScaffold(
    navigationShell: widget.navigationShell,
    tabs: const [
      ShellTab('Discover', Icons.home_outlined, Icons.home_rounded),
      ShellTab('Favorites', Icons.favorite_border, Icons.favorite),
      ShellTab('Search', Icons.search_outlined, Icons.search),
      ShellTab('Profile', Icons.person_outline, Icons.person),
    ],
  );
}
