import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/core_providers.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';

/// Ids of the user's favorite restaurants, saved on this device only.
class FavoritesNotifier extends Notifier<Set<int>> {
  late String _key;

  @override
  Set<int> build() {
    final userId = ref.watch(authProvider.select((auth) => auth.value?.id));
    _key = 'favorites_$userId';
    if (userId == null) return {};
    final saved = ref.watch(sharedPreferencesProvider).getStringList(_key);
    return {...?saved?.map(int.parse)};
  }

  Future<void> toggle(int restaurantId) async {
    final favorites = {...state};
    if (!favorites.remove(restaurantId)) favorites.add(restaurantId);
    state = favorites;
    await ref
        .read(sharedPreferencesProvider)
        .setStringList(_key, [for (final id in favorites) '$id']);
  }
}
