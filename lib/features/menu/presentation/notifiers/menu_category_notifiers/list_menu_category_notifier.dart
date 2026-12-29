import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';

import '../../providers/menu_category_providers.dart';

class ListMenuCategoryNotifier extends AsyncNotifier<List<MenuCategory>> {
  @override
  FutureOr<List<MenuCategory>> build() async {
    final getAllMenuCategory = ref.read(getAllMenuCategoryProvider);
    final result = await getAllMenuCategory(NoParams());
    return result.fold(
      (failure) {
        throw Exception(failure.message);
      },
      (menuCategories) {
        return menuCategories;
      },
    );
  }
}
