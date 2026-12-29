import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/network/network_info.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/repositories/restaurant_request_repository.dart';

import '../datasources/restaurant_request_remote_data_source.dart';

class RestaurantRequestRepositoryImpl implements RestaurantRequestRepository {
  final RestaurantRequestRemoteDataSource restaurantRequestRemoteDataSource;
  final NetworkInfo networkInfo;

  RestaurantRequestRepositoryImpl({
    required this.restaurantRequestRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, RestaurantRequest>> createRestaurantRequest(
    String name,
    String description,
    String address,
    RestaurantType restaurantType,
    String phoneNumber,
    String email,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await restaurantRequestRemoteDataSource
            .createRestaurantRequest(
              name,
              description,
              address,
              restaurantType,
              phoneNumber,
              email,
            );
        return Right(result);
      } catch (e) {
        return Left(
          ServerFailure("Repository Server Failure ${e.toString()} "),
        );
      }
    } else {
      return Left(NetworkFailure("Check Network (repository)"));
    }
  }
}
