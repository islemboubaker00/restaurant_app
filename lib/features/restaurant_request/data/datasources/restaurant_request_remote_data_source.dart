import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/core/config/app_config.dart';
import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:dio/dio.dart';
import 'package:reestaurant_app/core/errors/exception.dart';
import 'package:reestaurant_app/core/storage/secure_storage.dart';
import 'package:reestaurant_app/features/restaurant_request/data/models/restaurant_request_model.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';

import '../../../restaurant/domain/entities/restaurant_type.dart';

abstract class RestaurantRequestRemoteDataSource {
  Future<RestaurantRequestModel> createRestaurantRequest(
    String name,
    String description,
    String address,
    RestaurantType restaurantType,
    String phoneNumber,
    String email,
  );
  Future<List<RestaurantRequestModel>> getPendingRestaurantRequests();
  Future<RestaurantRequestModel> updateRestaurantRequestStatus(
    int id,
    RestaurantRequestStatus status,
  );
}

class RestaurantRequestRemoteDataSourceImpl
    implements RestaurantRequestRemoteDataSource {
  final Dio dio = Dio(
    BaseOptions(baseUrl: '${AppConfig.apiBaseUrl}/restaurant-requests'),
  );
  final SecureStorage secureStorage;

  RestaurantRequestRemoteDataSourceImpl({required this.secureStorage});

  @override
  Future<RestaurantRequestModel> createRestaurantRequest(
    String name,
    String description,
    String address,
    RestaurantType restaurantType,
    String phoneNumber,
    String email,
  ) async {
    try {
      final token = await secureStorage.getToken();
      final response = await dio.post(
        "",
        data: {
          'name': name,
          'description': description,
          'restaurantType': restaurantType.name,
          'address': address,
          'phoneNumber': phoneNumber,
          'email': email,
        },
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      if (isSuccess(response.statusCode)) {
        return RestaurantRequestModel.fromJson(response.data);
      } else {
        return throw ServerException();
      }
    } catch (e) {
      logDebug('CREATE RESTAURANT REQUEST ERROR: $e');
      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<List<RestaurantRequestModel>> getPendingRestaurantRequests() async {
    try {
      final token = await secureStorage.getToken();
      final response = await dio.get(
        "",
        queryParameters: {'status': RestaurantRequestStatus.PENDING.name},
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      if (isSuccess(response.statusCode)) {
        return parseList(response.data, RestaurantRequestModel.fromJson);
      } else {
        return throw ServerException();
      }
    } catch (e) {
      logDebug('GET RESTAURANT REQUESTS ERROR: $e');
      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<RestaurantRequestModel> updateRestaurantRequestStatus(
    int id,
    RestaurantRequestStatus status,
  ) async {
    try {
      final token = await secureStorage.getToken();
      final response = await dio.patch(
        "/$id/status",
        data: {'status': status.name},
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      if (isSuccess(response.statusCode)) {
        return RestaurantRequestModel.fromJson(response.data);
      } else {
        return throw ServerException();
      }
    } catch (e) {
      logDebug('UPDATE RESTAURANT REQUEST STATUS ERROR: $e');
      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }
}
