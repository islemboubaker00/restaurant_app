import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/domain/usecases/get_all_menu_category.dart';

import '../../providers/menu_category_providers.dart';

class ListMenuCategoryNotifier extends AsyncNotifier<List<MenuCategory>> {
  final int restaurantId;

  ListMenuCategoryNotifier(this.restaurantId);

  @override
  FutureOr<List<MenuCategory>> build() async {
    final getAllMenuCategory = ref.read(getAllMenuCategoryProvider);
    final result = await getAllMenuCategory(
        GetAllMenuCategoryParams(restaurantId: restaurantId)
    );
    return result.fold(
      (failure) {
        throw failure;
      },
      (menuCategories) {
        return menuCategories;
      },
    );
  }
}
