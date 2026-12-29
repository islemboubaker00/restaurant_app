import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_item.dart';
import 'package:reestaurant_app/features/menu/domain/usecases/get_menu_items_by_category_id.dart';
import 'package:reestaurant_app/features/menu/presentation/notifiers/menu_item_notifiers/list_menu_item_notifier.dart';
import 'package:reestaurant_app/features/menu/presentation/notifiers/menu_item_notifiers/menu_item_notifier.dart';

import '../../domain/usecases/create_menu_item.dart';
import '../../domain/usecases/delete_menu_item.dart';
import '../../domain/usecases/get_menu_item.dart';
import '../../domain/usecases/update_menu_item.dart';
import 'menu_category_providers.dart';

final menuItemProvider = AsyncNotifierProvider<MenuItemNotifier,MenuItem?>(
  MenuItemNotifier.new
);
final listMenuProvider = AsyncNotifierProvider<ListMenuItemNotifier,List<MenuItem>>(
  ListMenuItemNotifier.new
);
final createMenuItemProvider = Provider<CreateMenuItem>(
        (ref){
      return CreateMenuItem(menuRepository: ref.watch(menuRepositoryProvider));
    }
);
final deleteMenuItemProvider = Provider<DeleteMenuItem>(
        (ref){
      return DeleteMenuItem(menuRepository: ref.watch(menuRepositoryProvider));
    }
);
final updateMenuItemProvider = Provider<UpdateMenuItem>(
        (ref){
      return UpdateMenuItem(menuRepository: ref.watch(menuRepositoryProvider));
    }
);
final getMenuItemProvider = Provider<GetMenuItem>(
        (ref){
      return GetMenuItem(menuRepository: ref.watch(menuRepositoryProvider));
    }
);
final getMenuItemsByCategoryIdProvider = Provider<GetMenuItemsByCategoryId>(
        (ref){
      return GetMenuItemsByCategoryId(menuRepository: ref.watch(menuRepositoryProvider));
    }
);