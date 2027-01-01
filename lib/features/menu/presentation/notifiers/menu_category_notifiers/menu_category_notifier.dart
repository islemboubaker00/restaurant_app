import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/domain/usecases/create_menu_category.dart';

import '../../../domain/usecases/delete_menu_category.dart';
import '../../../domain/usecases/get_menu_category.dart';
import '../../../domain/usecases/update_menu_category.dart';
import '../../providers/menu_category_providers.dart';

class MenuCategoryNotifier extends AsyncNotifier<MenuCategory?> {
  @override
  FutureOr<MenuCategory?> build() {
    return null;
  }

  Future<void> createMenuCategory(String name, String description) async {
    state = const AsyncLoading();
    final createMenuCategory = ref.read(createMenuCategoryProvider);
    final result = await createMenuCategory(
      CreateMenuCategoryParams(name: name, description: description),
    );
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (menuCategory) {
        state = AsyncData(menuCategory);
      },
    );
  }

  Future<void> getMenuCategory(int id) async {
    state = const AsyncLoading();
    final getMenuCategory = ref.read(getMenuCategoryProvider);
    final result = await getMenuCategory(GetMenuCategoryParams(id: id));
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
      },
      (menuCategory) {
        state = AsyncData(menuCategory);
      },
    );
  }

  Future<void> updateMenuCategory(int id, String name, String description) async{
    state = const AsyncLoading();
    final updateMenuCategory = ref.read(updateMenuCategoryProvider);
    final result = await updateMenuCategory(
        UpdateMenuCategoryParams(id: id, name: name, description: description)
    );
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        }, (menuCategory){
      state = AsyncData(menuCategory);
    });}
  Future<void> deleteMenuCategory(int id) async{
    state = const AsyncLoading();
    final deleteMenuCategory = ref.read(deleteMenuCategoryProvider);
    final result = await deleteMenuCategory(
        DeleteMenuCategoryParams(id:id)
    );
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        }, (_){
          state = const AsyncData(null);
        }
    );
  }
}
