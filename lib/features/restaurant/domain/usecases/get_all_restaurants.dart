import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/repositories/restaurant_repository.dart';


class GetAllRestaurant extends UseCase<List<Restaurant>,NoParams>{
  final RestaurantRepository restaurantRepository;

  GetAllRestaurant({required this.restaurantRepository});

  @override
  Future<Either<Failure, List<Restaurant>>> call(NoParams params) async{
    return await restaurantRepository.getAllRestaurants();
  }
}