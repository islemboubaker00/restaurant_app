import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/navigation/app_router.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/core_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      // Screens have a "Try again" button instead of silent retries.
      retry: (_, _) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Seatly',
      debugShowCheckedModeBanner: false,
      theme: SeatlyTheme.lightTheme,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
