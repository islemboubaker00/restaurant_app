import 'dart:ffi';
import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_item.dart';

abstract class MenuRepository {
  Future<Either<Failure, MenuCategory>> createMenuCategory(
    String name,
    String description,
  );
  Future<Either<Failure, MenuCategory>> getMenuCategory(int id);
  Future<Either<Failure, List<MenuCategory>>> getAllMenuCategory();
  Future<Either<Failure, MenuCategory>> updateMenuCategory(
    int id,
    String name,
    String description,
  );
  Future<Either<Failure, void>> deleteMenuCategory(int id);
  Future<Either<Failure, MenuItem>> createMenuItem(
    String name,
    String description,
    Long price,
    int menuCategoryId,
  );
  Future<Either<Failure, MenuItem>> getMenuItem(int id);
  Future<Either<Failure, List<MenuItem>>> getMenuItemsByCategoryId(int id);
  Future<Either<Failure, MenuItem>> updateMenuItem(
    int id,
    String name,
    String description,
    Long price,
  );
  Future<Either<Failure, void>> deleteMenuItem(int id);
}
