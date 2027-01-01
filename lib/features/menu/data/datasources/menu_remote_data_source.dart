import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/core/config/app_config.dart';
import 'package:reestaurant_app/core/utils/app_logger.dart';

import 'package:dio/dio.dart';
import 'package:reestaurant_app/core/storage/secure_storage.dart';
import 'package:reestaurant_app/features/menu/data/models/menu_category_model.dart';

import '../../../../core/errors/exception.dart';
import '../models/menu_item_model.dart';

abstract class MenuRemoteDataSource {
  Future<MenuCategoryModel> createMenuCategory(
      String name,
      String description,
      );
  Future<MenuCategoryModel> getMenuCategory(int id);
  Future<List<MenuCategoryModel>> getAllMenuCategory(int restaurantId);
  Future<MenuCategoryModel> updateMenuCategory(
      int id,
      String name,
      String description,
      );
  Future<void> deleteMenuCategory(int id);
  Future<MenuItemModel> createMenuItem(
      String name,
      String description,
      num price,
      int menuCategoryId,
      );
  Future<MenuItemModel> getMenuItem(int id);
  Future<List<MenuItemModel>> getMenuItemsByCategoryId(int id);
  Future<MenuItemModel> updateMenuItem(
      int id,
      String name,
      String description,
      num price,
      );
  Future<void> deleteMenuItem(int id);
}
class MenuRemoteDataSourceImpl implements MenuRemoteDataSource {
  final Dio dio = Dio(
      BaseOptions(
        baseUrl: '${AppConfig.apiBaseUrl}/menu'
  ));
  final SecureStorage secureStorage;

  MenuRemoteDataSourceImpl({
    required this.secureStorage
  });

  @override
  Future<MenuCategoryModel> createMenuCategory(String name, String description) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.post(
        "/categories",
          data: {
        'name': name,
        'description': description
      },options: Options(
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token"
        }
      ));
      if(isSuccess(response.statusCode)){
        return MenuCategoryModel.fromJson(response.data);
      }else{
        return throw ServerException();
      }

    }catch(e){
      logDebug('CREATE MenuCategory ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<MenuItemModel> createMenuItem(String name, String description, num price, int menuCategoryId) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.post(
          "/items",
          data: {
            'name': name,
            'description': description,
            'price': price,
            'menuCategoryId': menuCategoryId
          },options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token"
          }
      ));
      if(isSuccess(response.statusCode)){
        return MenuItemModel.fromJson(response.data);
      }else{
        return throw ServerException();
      }

    }catch(e){
      logDebug('CREATE MenuItem ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<void> deleteMenuCategory(int id) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.delete(
          "/categories/$id"
          ,options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token"
          }
      ));
      if(isSuccess(response.statusCode)){
        return ;
      }else{
        throw ServerException();
      }

    }catch(e){
      logDebug('DELETE MenuCategory ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<void> deleteMenuItem(int id) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.delete(
          "/items/$id"
          ,options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token"
          }
      ));
      if(isSuccess(response.statusCode)){
        return ;
      }else{
        throw ServerException();
      }

    }catch(e){
      logDebug('DELETE MenuItem ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<List<MenuCategoryModel>> getAllMenuCategory(int restaurantId) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.get(
          "/categories",
          queryParameters: {
            'restaurantId': restaurantId
          },
          options: Options(
          headers: {
            "Content-Type": "application/json",
            if (token != null) "Authorization": "Bearer $token"
          }
      ));
      if(isSuccess(response.statusCode)){
        return (response.data as List).map(
            (json) => MenuCategoryModel.fromJson(json)
        ).toList();
      }else{
        return throw ServerException();
      }

    }catch(e){
      logDebug('Get MENU CATEGORIES ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<MenuCategoryModel> getMenuCategory(int id) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.get("/categories/$id",
          data: {
            'id':id
          },
          options: Options(
              headers: {
                "Content-Type": "application/json",
                if (token != null) "Authorization": "Bearer $token"
              }
          ));
      if(isSuccess(response.statusCode)){
        return MenuCategoryModel.fromJson(response.data);
      }else{
        return throw ServerException();
      }

    }catch(e){
      logDebug('Get MENU CATEGORY ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<MenuItemModel> getMenuItem(int id) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.get("/items/$id",
          data: {
            'id':id
          },
          options: Options(
              headers: {
                "Content-Type": "application/json",
                if (token != null) "Authorization": "Bearer $token"
              }
          ));
      if(isSuccess(response.statusCode)){
        return MenuItemModel.fromJson(response.data);
      }else{
        return throw ServerException();
      }

    }catch(e){
      logDebug('Get MENU ITEM ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<MenuCategoryModel> updateMenuCategory(int id, String name, String description) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.put("/categories/$id",
          data: {
            'id':id,
            'name': name,
            'description': description
          },
          options: Options(
              headers: {
                "Content-Type": "application/json",
                "Authorization": "Bearer $token"
              }
          ));
      if(isSuccess(response.statusCode)){
        return MenuCategoryModel.fromJson(response.data);
      }else{
        return throw ServerException();
      }

    }catch(e){
      logDebug('Get UPDATE CATEGORY ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<MenuItemModel> updateMenuItem(int id, String name, String description, num price) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.put("/items/$id",
          data: {
            'id':id,
            'name':name,
            'description': description,
            'price': price
          },
          options: Options(
              headers: {
                "Content-Type": "application/json",
                "Authorization": "Bearer $token"
              }
          ));
      if(isSuccess(response.statusCode)){
        return MenuItemModel.fromJson(response.data);
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('UPDATE MENU ITEM ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<List<MenuItemModel>> getMenuItemsByCategoryId(int id) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.get("/categories/$id/items",
          data: {
            'id':id
          },
          options: Options(
              headers: {
                "Content-Type": "application/json",
                if (token != null) "Authorization": "Bearer $token"
              }
          ));
      if(isSuccess(response.statusCode)){
        return (response.data as List)
            .map(
            (json) => MenuItemModel.fromJson(json)
        ).toList();
      }else{
        return throw ServerException();
      }

    }catch(e){
      logDebug('Get MENU CATEGORIES ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }
}