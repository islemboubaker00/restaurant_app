import 'package:reestaurant_app/core/utils/app_logger.dart';

import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/network/network_info.dart';
import 'package:reestaurant_app/features/menu/data/datasources/menu_remote_data_source.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_item.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';

class MenuRepositoryImpl implements MenuRepository{
  final NetworkInfo networkInfo;
  final MenuRemoteDataSource menuRemoteDataSource;

  MenuRepositoryImpl({
    required this.networkInfo,
    required this.menuRemoteDataSource
  });
  @override
  Future<Either<Failure, MenuCategory>> createMenuCategory(
      String name,
      String description
      ) async{
    if(await networkInfo.isConnected){
      try{
        final result = await menuRemoteDataSource.createMenuCategory(name, description);
        return Right(result);
      }catch(e, stackTrace) {
        logDebug('CREATE MENU CATEGORY REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("CREATE MENU CATEGORY Failure (Repository)"));
      }
    }else{
      return Left(NetworkFailure("CHECK NETWORK"));
    }
  }

  @override
  Future<Either<Failure, MenuItem>> createMenuItem(
      String name,
      String description,
      num price,
      int menuCategoryId
      ) async{
    if(await networkInfo.isConnected){
      try{
        final result = await menuRemoteDataSource.createMenuItem(name, description, price, menuCategoryId);
        return Right(result);
      }catch(e, stackTrace) {
        logDebug('CREATE MENU ITEM REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("CREATE MENU ITEM Failure (Repository)"));
      }
    }else{
      return Left(NetworkFailure("CHECK NETWORK"));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMenuCategory(int id) async{
    if(await networkInfo.isConnected){
      try{
        await menuRemoteDataSource.deleteMenuCategory(id);
        return Right(null);
      }catch(e, stackTrace) {
        logDebug('DELETE MENU Category REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("DELETE MENU Category Failure (Repository)"));
      }
    }else{
      return Left(NetworkFailure("CHECK NETWORK"));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMenuItem(int id) async{
    if(await networkInfo.isConnected){
      try{
        await menuRemoteDataSource.deleteMenuItem(id);
        return Right(null);
      }catch(e, stackTrace) {
        logDebug('DELETE MENU Item REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("DELETE MENU Item Failure (Repository)"));
      }
    }else{
      return Left(NetworkFailure("CHECK NETWORK"));
    }
  }

  @override
  Future<Either<Failure, List<MenuCategory>>> getAllMenuCategory(int restaurantId) async{
    if(await networkInfo.isConnected){
      try{
        final result = await menuRemoteDataSource.getAllMenuCategory(restaurantId);
        return Right(result);
      }catch(e, stackTrace) {
        logDebug('GET ALL MENU CATEGORIES Item REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("GET ALL MENU CATEGORIES Item Failure (Repository)"));
      }
    }else{
      return Left(NetworkFailure("CHECK NETWORK"));
    }
  }

  @override
  Future<Either<Failure, MenuCategory>> getMenuCategory(int id) async{
    if(await networkInfo.isConnected){
      try{
        final result = await menuRemoteDataSource.getMenuCategory(id);
        return Right(result);
      }catch(e, stackTrace) {
        logDebug('GET MENU CATEGORY REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("GET MENU CATEGORY Failure (Repository)"));
      }
    }else{
      return Left(NetworkFailure("CHECK NETWORK"));
    }
  }

  @override
  Future<Either<Failure, MenuItem>> getMenuItem(int id) async{
    if(await networkInfo.isConnected){
      try{
        final result = await menuRemoteDataSource.getMenuItem(id);
        return Right(result);
      }catch(e, stackTrace) {
        logDebug('GET MENU ITEM REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("GET MENU ITEM Failure (Repository)"));
      }
    }else{
      return Left(NetworkFailure("CHECK NETWORK"));
    }
  }

  @override
  Future<Either<Failure, List<MenuItem>>> getMenuItemsByCategoryId(int id) async{
    if(await networkInfo.isConnected){
      try{
        final result = await menuRemoteDataSource.getMenuItemsByCategoryId(id);
        return Right(result);
      }catch(e, stackTrace) {
        logDebug('GET MENU ITEMS BY CATEGORY REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("GET MENU ITEMS BY CATEGORY Failure (Repository)"));
      }
    }else{
      return Left(NetworkFailure("CHECK NETWORK"));
    }
  }

  @override
  Future<Either<Failure, MenuCategory>> updateMenuCategory(
      int id,
      String name,
      String description
      ) async{
    if(await networkInfo.isConnected){
      try{
        final result = await menuRemoteDataSource.updateMenuCategory(id, name, description);
        return Right(result);
      }catch(e, stackTrace) {
        logDebug('UPDATE MENU CATEGORY REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("UPDATE MENU CATEGORY Failure (Repository)"));
      }
    }else{
      return Left(NetworkFailure("CHECK NETWORK"));
    }
  }

  @override
  Future<Either<Failure, MenuItem>> updateMenuItem(int id, String name, String description, num price) async{
    if(await networkInfo.isConnected){
      try{
        final result = await menuRemoteDataSource.updateMenuItem(id, name, description, price);
        return Right(result);
      }catch(e, stackTrace) {
        logDebug('UPDATE MENU ITEM REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("UPDATE MENU ITEM Failure (Repository)"));
      }
    }else{
      return Left(NetworkFailure("CHECK NETWORK"));
    }
  }

}