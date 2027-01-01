import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/core/config/app_config.dart';
import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:dio/dio.dart';
import 'package:reestaurant_app/core/errors/exception.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../domain/entities/restaurant_type.dart';
import '../models/restaurant_model.dart';

abstract class RestaurantRemoteDataSource {
  Future<RestaurantModel> createRestaurant(
      String name,
      RestaurantType restaurantType,
      String address,
      String phoneNumber,
      String email,
      );
  Future<RestaurantModel> updateRestaurant(
      int id,
      String name,
      RestaurantType restaurantType,
      String address,
      String phoneNumber,
      String email,
      String? imageUrl,
      );
  Future<List<RestaurantModel>> getAllRestaurants();
  Future<RestaurantModel> getRestaurant(int id);
  Future<void> deleteRestaurant(int id);
}
class RestaurantRemoteDataSourceImpl implements RestaurantRemoteDataSource{
  final Dio dio = Dio(
      BaseOptions(
          baseUrl: '${AppConfig.apiBaseUrl}/restaurant'
      ));
  final SecureStorage secureStorage;

  RestaurantRemoteDataSourceImpl({required this.secureStorage});
  @override
  Future<List<RestaurantModel>> getAllRestaurants() async {
    logDebug('========== GET ALL RESTAURANTS ==========');
    logDebug('STEP 1: Sending GET request');

    try {
      final response = await dio.get(
        "",
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      logDebug('STEP 2: HTTP RESPONSE RECEIVED');
      logDebug('STATUS CODE: ${response.statusCode}');

      logDebug('STEP 3: Parsing JSON');

      final restaurants = (response.data as List)
          .map((json) => RestaurantModel.fromJson(json))
          .toList();

      logDebug('STEP 4: JSON PARSING SUCCESS');
      logDebug('RESTAURANTS COUNT: ${restaurants.length}');
      logDebug('========================================');

      return restaurants;

    } on DioException catch (e) {
      logDebug('========== DIO ERROR ==========');
      logDebug('TYPE: ${e.type}');
      logDebug('MESSAGE: ${e.message}');
      logDebug('STATUS CODE: ${e.response?.statusCode}');
      logDebug('REQUEST URL: ${e.requestOptions.uri}');
      logDebug('===============================');

      throw ServerException();

    } catch (e, stackTrace) {
      logDebug('========== PARSING ERROR ==========');
      logDebug('ERROR TYPE: ${e.runtimeType}');
      logDebug('ERROR: $e');
      logDebug('STACK TRACE: $stackTrace');
      logDebug('===================================');

      rethrow;
    }
  }
  @override
  Future<RestaurantModel> createRestaurant(
      String name,
      RestaurantType restaurantType,
      String address,
      String phoneNumber,
      String email
      ) async{
    try{
      final token = await secureStorage.getToken();
      final result = await dio.post("",
          data: {
            'name': name,
            'restaurantType': restaurantType.name,
            'address': address,
            'phoneNumber': phoneNumber,
            'email': email
          },
          options: Options(headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token"
          }
          ));
      if(isSuccess(result.statusCode)){
        return RestaurantModel.fromJson(result.data);
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('CREATE RESTAURANT ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<void> deleteRestaurant(int id) async{
    try{
      final token = await secureStorage.getToken();
      final response= await dio.delete("/$id",
          options: Options(
            headers: {
              "Accept": "application/json",
              "Authorization": "Bearer $token"
            }
          ));
      if(isSuccess(response.statusCode)){
        return;
      }else{
        throw ServerException();
      }
    }catch(e){
      logDebug('DELETE RESTAURANT ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<RestaurantModel> getRestaurant(int id) async{
    try{
      final token = await secureStorage.getToken();
      final response = await dio.get("/$id", options: Options(
          headers: {
            "Accept": "application/json",
            if (token != null) "Authorization": "Bearer $token"
          }
      ));
      if(isSuccess(response.statusCode)){
        return RestaurantModel.fromJson(response.data);
      }else{
        return throw ServerException();
      }
    }catch(e){
      logDebug('GET RESTAURANT ERROR: $e');
      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<RestaurantModel> updateRestaurant(
      int id,
      String name,
      RestaurantType restaurantType,
      String address,
      String phoneNumber,
      String email,
      String? imageUrl
      ) async{
        try{
          final token = await secureStorage.getToken();
          final result = await dio.put("/$id",
              data: {
                'name': name,
                'restaurantType': restaurantType.name,
                'address': address,
                'phoneNumber': phoneNumber,
                'email': email,
                'imageUrl': imageUrl
              },
              options: Options(headers: {
                "Accept": "application/json",
                "Authorization": "Bearer $token"
              }
              ));
          if(isSuccess(result.statusCode)){
            return RestaurantModel.fromJson(result.data);
          }else{
            return throw ServerException();
          }
        }catch(e){
          logDebug('UPDATE RESTAURANT ERROR: $e');

          if (e is DioException) {
            logDebug('STATUS CODE: ${e.response?.statusCode}');
          }
          rethrow;
        }
  }

}