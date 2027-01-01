import 'package:reestaurant_app/core/utils/app_logger.dart';
import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/network/network_info.dart';
import 'package:reestaurant_app/features/restaurant/data/datasources/restaurant_remote_data_source.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';
import 'package:reestaurant_app/features/restaurant/domain/repositories/restaurant_repository.dart';

class RestaurantRepositoryImpl implements RestaurantRepository {
  final NetworkInfo networkInfo;
  final RestaurantRemoteDataSource restaurantRemoteDataSource;

  RestaurantRepositoryImpl({
    required this.networkInfo,
    required this.restaurantRemoteDataSource,
  });

  @override
  Future<Either<Failure, Restaurant>> createRestaurant(
      String name,
      RestaurantType restaurantType,
      String address,
      String phoneNumber,
      String email,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final response = await restaurantRemoteDataSource.createRestaurant(
          name,
          restaurantType,
          address,
          phoneNumber,
          email,
        );
        return Right(response);
      } catch (e, stackTrace) {
        logDebug('CREATE RESTAURANT REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("Create Restaurant Failure (Repository)"));
      }
    } else {
      return Left(NetworkFailure("Check Network"));
    }
  }

  @override
  Future<Either<Failure, void>> deleteRestaurant(int id) async {
    if (await networkInfo.isConnected) {
      try {
        await restaurantRemoteDataSource.deleteRestaurant(id);
        return Right(null);
      } catch (e, stackTrace) {
        logDebug('DELETE RESTAURANT REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("Delete Restaurant Failure (Repository)"));
      }
    } else {
      return Left(NetworkFailure("Check Network"));
    }
  }

  @override
  Future<Either<Failure, List<Restaurant>>> getAllRestaurants() async {
    logDebug('========== RESTAURANT REPOSITORY ==========');
    logDebug('STEP 4: Repository method reached');

    try {
      final isConnected = await networkInfo.isConnected;

      logDebug('NETWORK CONNECTED: $isConnected');

      if (!isConnected) {
        logDebug('NETWORK ERROR: No internet connection');
        return Left(NetworkFailure("Check Network"));
      }

      logDebug('STEP 5: Calling Remote Data Source');

      final response =
      await restaurantRemoteDataSource.getAllRestaurants();

      logDebug('STEP 6: Remote Data Source returned successfully');
      logDebug('RESTAURANTS COUNT: ${response.length}');

      logDebug('STEP 7: Repository returning Right');

      return Right(response);

    } catch (e, stackTrace) {
      logDebug('========== GET RESTAURANTS REPOSITORY ERROR ==========');
      logDebug('ERROR TYPE: ${e.runtimeType}');
      logDebug('ERROR MESSAGE: $e');
      logDebug('STACK TRACE: $stackTrace');
      logDebug('======================================================');

      return Left(ServerFailure("Get Restaurants Failure (Repository)"));
    }
  }

  @override
  Future<Either<Failure, Restaurant>> getRestaurant(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final response = await restaurantRemoteDataSource.getRestaurant(id);
        return Right(response);
      } catch (e, stackTrace) {
        logDebug('GET RESTAURANT REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("Get Restaurant Failure (Repository)"));
      }
    } else {
      return Left(NetworkFailure("Check Network"));
    }
  }

  @override
  Future<Either<Failure, Restaurant>> updateRestaurant(
      int id,
      String name,
      RestaurantType restaurantType,
      String address,
      String phoneNumber,
      String email,
      String? imageUrl,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final response = await restaurantRemoteDataSource.updateRestaurant(
          id,
          name,
          restaurantType,
          address,
          phoneNumber,
          email,
          imageUrl,
        );
        return Right(response);
      } catch (e, stackTrace) {
        logDebug('UPDATE RESTAURANT REPOSITORY ERROR: $e');
        logDebug('$stackTrace');
        return Left(ServerFailure("Update Restaurant Failure (Repository)"));
      }
    } else {
      return Left(NetworkFailure("Check Network"));
    }
  }
}