import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/repositories/restaurant_repository.dart';


class GetRestaurant extends UseCase<Restaurant,GetRestaurantParams>{
  final RestaurantRepository restaurantRepository;

  GetRestaurant({required this.restaurantRepository});

  @override
  Future<Either<Failure, Restaurant>> call(GetRestaurantParams params) async{
    return await restaurantRepository.getRestaurant(params.id);
  }
}
class GetRestaurantParams {
  final int id;
  GetRestaurantParams({
    required this.id
  });

}