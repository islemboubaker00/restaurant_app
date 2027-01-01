import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/core_providers.dart';
import 'package:reestaurant_app/features/menu/data/datasources/menu_remote_data_source.dart';
import 'package:reestaurant_app/features/menu/data/repositoriesImpl/menu_repository_impl.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';
import 'package:reestaurant_app/features/menu/domain/usecases/create_menu_category.dart';
import 'package:reestaurant_app/features/menu/presentation/notifiers/menu_category_notifiers/list_menu_category_notifier.dart';
import 'package:reestaurant_app/features/menu/presentation/notifiers/menu_category_notifiers/menu_category_notifier.dart';

import '../../domain/usecases/delete_menu_category.dart';
import '../../domain/usecases/get_all_menu_category.dart';
import '../../domain/usecases/get_menu_category.dart';
import '../../domain/usecases/update_menu_category.dart';

final menuCategoryProvider =
    AsyncNotifierProvider<MenuCategoryNotifier, MenuCategory?>(
      MenuCategoryNotifier.new,
    );
final listMenuCategoryProvider =
    AsyncNotifierProvider.family<ListMenuCategoryNotifier, List<MenuCategory>, int>(
      ListMenuCategoryNotifier.new,
    );
final menuRemoteDataSourceProvider = Provider<MenuRemoteDataSource>((ref) {
  return MenuRemoteDataSourceImpl(
    secureStorage: ref.watch(secureStorageProvider),
  );
});
final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  return MenuRepositoryImpl(
    networkInfo: ref.watch(networkInfoProvider),
    menuRemoteDataSource: ref.watch(menuRemoteDataSourceProvider),
  );
});
final createMenuCategoryProvider = Provider<CreateMenuCategory>((ref) {
  return CreateMenuCategory(menuRepository: ref.watch(menuRepositoryProvider));
});
final deleteMenuCategoryProvider = Provider<DeleteMenuCategory>((ref) {
  return DeleteMenuCategory(menuRepository: ref.watch(menuRepositoryProvider));
});
final updateMenuCategoryProvider = Provider<UpdateMenuCategory>((ref) {
  return UpdateMenuCategory(menuRepository: ref.watch(menuRepositoryProvider));
});
final getMenuCategoryProvider = Provider<GetMenuCategory>((ref) {
  return GetMenuCategory(menuRepository: ref.watch(menuRepositoryProvider));
});
final getAllMenuCategoryProvider = Provider<GetAllMenuCategory>((ref) {
  return GetAllMenuCategory(menuRepository: ref.watch(menuRepositoryProvider));
});
