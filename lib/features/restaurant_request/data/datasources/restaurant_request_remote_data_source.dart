import 'package:reestaurant_app/core/config/app_config.dart';
import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:dio/dio.dart';
import 'package:reestaurant_app/core/errors/exception.dart';
import 'package:reestaurant_app/core/storage/secure_storage.dart';
import 'package:reestaurant_app/features/restaurant_request/data/models/restaurant_request_model.dart';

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
          'restaurantType': restaurantType,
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
      if (response.statusCode == 200) {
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
}
