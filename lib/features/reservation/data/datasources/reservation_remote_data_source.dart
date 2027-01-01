import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/core/config/app_config.dart';
import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:dio/dio.dart';
import 'package:reestaurant_app/core/storage/secure_storage.dart';
import 'package:reestaurant_app/features/reservation/data/models/reservation_model.dart';

import '../../../../core/errors/exception.dart';
import '../../domain/entities/reservation_status.dart';

abstract class ReservationRemoteDataSource {
  Future<ReservationModel> createReservation(
    int restaurantId,
    String phoneNumber,
    DateTime reservationDate,
    int peopleCount,
  );
  Future<ReservationModel> updateReservation(
    int id,
    String phoneNumber,
    DateTime reservationDate,
    int peopleCount,
  );
  Future<ReservationModel> updateReservationStatus(
    int id,
    ReservationStatus status,
  );
  Future<ReservationModel> getReservation(int id);
  Future<List<ReservationModel>> getAllReservations();
  Future<void> deleteReservation(int id);
}

class ReservationRemoteDataSourceImpl implements ReservationRemoteDataSource {
  final Dio dio = Dio(
    BaseOptions(baseUrl: '${AppConfig.apiBaseUrl}/reservation'),
  );

  final SecureStorage secureStorage;

  ReservationRemoteDataSourceImpl({required this.secureStorage});
  @override
  Future<ReservationModel> createReservation(
    int restaurantId,
    String phoneNumber,
    DateTime reservationDate,
    int peopleCount,
  ) async {
    try {
      final token = await secureStorage.getToken();
      final result = await dio.post(
        "",
        data: {
          'restaurantId': restaurantId,
          'phoneNumber': phoneNumber,
          'reservationDate': reservationDate.toIso8601String(),
          'peopleCount': peopleCount,
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      if (isSuccess(result.statusCode)) {
        return ReservationModel.fromJson(result.data);
      } else {
        return throw ServerException();
      }
    } catch (e) {
      logDebug('CREATE RESERVATION ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<void> deleteReservation(int id) async {
    try {
      final token = await secureStorage.getToken();
      final result = await dio.delete(
        "/$id",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      if (isSuccess(result.statusCode)) {
        return;
      } else {
        throw ServerException();
      }
    } catch (e) {
      logDebug('DELETE RESERVATION ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<List<ReservationModel>> getAllReservations() async {
    try {
      final token = await secureStorage.getToken();
      final result = await dio.get(
        "",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      if (isSuccess(result.statusCode)) {
        return (result.data as List)
            .map((e) => ReservationModel.fromJson(e))
            .toList();
      } else {
        return throw ServerException();
      }
    } catch (e) {
      logDebug('GET ALL RESERVATIONS ERROR: $e');
      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<ReservationModel> getReservation(int id) async {
    try {
      final token = await secureStorage.getToken();
      final result = await dio.get(
        "/$id",
        data: {'id': id},
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      if (isSuccess(result.statusCode)) {
        return ReservationModel.fromJson(result.data);
      } else {
        return throw ServerException();
      }
    } catch (e) {
      logDebug('GET RESERVATION ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<ReservationModel> updateReservation(
    int id,
    String phoneNumber,
    DateTime reservationDate,
    int peopleCount,
  ) async {
    try {
      final token = await secureStorage.getToken();
      final result = await dio.put(
        "/$id",
        data: {
          'id': id,
          'phoneNumber': phoneNumber,
          'reservationDate': reservationDate.toIso8601String(),
          'peopleCount': peopleCount,
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      if (isSuccess(result.statusCode)) {
        return ReservationModel.fromJson(result.data);
      } else {
        return throw ServerException();
      }
    } catch (e) {
      logDebug('UPDATE RESERVATION ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }

  @override
  Future<ReservationModel> updateReservationStatus(
    int id,
    ReservationStatus status,
  ) async {
    try {
      final token = await secureStorage.getToken();
      final result = await dio.patch(
        "/$id/status",
        data: {'status': status.name},
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      if (isSuccess(result.statusCode)) {
        return ReservationModel.fromJson(result.data);
      } else {
        return throw ServerException();
      }
    } catch (e) {
      logDebug('UPDATE RESERVATION STATUS ERROR: $e');

      if (e is DioException) {
        logDebug('STATUS CODE: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }
}
