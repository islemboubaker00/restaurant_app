import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/menu/domain/usecases/create_menu_item.dart';
import 'package:reestaurant_app/features/menu/domain/usecases/get_menu_item.dart';
import 'package:reestaurant_app/features/menu/domain/usecases/update_menu_item.dart';
import 'package:reestaurant_app/features/menu/presentation/providers/menu_item_providers.dart';

import '../../../domain/entities/menu_item.dart';
import '../../../domain/usecases/delete_menu_item.dart';

class MenuItemNotifier extends AsyncNotifier<MenuItem?>{
  @override
  FutureOr<MenuItem?> build() {
    return null;
  }
  Future<void> createMenuItem(
      String name,
      String description,
      num price,
      int menuCategoryId,
      )async{
    state = const AsyncLoading();
    final createMenuItem = ref.read(createMenuItemProvider);
    final result = await createMenuItem(
        CreateMenuItemParams(name: name, description: description, price: price, menuCategoryId: menuCategoryId)
    );
    result.fold(
      (failure){
        state = AsyncError(failure, StackTrace.current);
      },
      (menuItem){
        state = AsyncData(menuItem);
      }
    );
  }
  Future<void> getMenuItem(int id)async{
    state = const AsyncLoading();
    final getMenuItem = ref.read(getMenuItemProvider);
    final result = await getMenuItem(
        GetMenuItemParams(id: id)
    );
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        },
            (menuItem){
          state = AsyncData(menuItem);
        }
    );
  }
  Future<void> updateMenuItem(
      int id,
      String name,
      String description,
      num price,
      )async{
    state = const AsyncLoading();
    final updateMenuItem = ref.read(updateMenuItemProvider);
    final result = await updateMenuItem(
      UpdateMenuItemParams(id: id, name: name, description: description, price: price)
    );
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        },
            (menuItem){
          state = AsyncData(menuItem);
        }
    );
  }
  Future<void> deleteMenuItem(int id)async{
    state = const AsyncLoading();
    final deleteMenuItem = ref.read(deleteMenuItemProvider);
    final result = await deleteMenuItem(
        DeleteMenuItemParams(id: id)
    );
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        },
            (_){
          state = const AsyncData(null);
        }
    );
  }
}