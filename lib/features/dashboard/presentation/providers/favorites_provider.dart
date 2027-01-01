import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/dashboard/presentation/notifiers/favorites_notifier.dart';

final favoritesProvider = NotifierProvider<FavoritesNotifier, Set<int>>(
  FavoritesNotifier.new,
);
