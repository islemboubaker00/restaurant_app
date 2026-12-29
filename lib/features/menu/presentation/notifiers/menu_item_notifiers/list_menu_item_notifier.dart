import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/entities/menu_item.dart';
import '../../../domain/usecases/get_menu_items_by_category_id.dart';
import '../../providers/menu_item_providers.dart';

class ListMenuItemNotifier extends AsyncNotifier<List<MenuItem>>{
  @override
  FutureOr<List<MenuItem>> build() {
    return [];
  }
  Future<void> getMenuItemsByCategoryId(int id)async{
    state = const AsyncLoading();
    final getMenuItemsByCategoryId = ref.read(getMenuItemsByCategoryIdProvider);
    final result = await getMenuItemsByCategoryId(
        GetMenuItemsByCategoryIdParams(id: id)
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
}