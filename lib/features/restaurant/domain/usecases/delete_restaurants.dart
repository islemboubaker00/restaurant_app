import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/restaurant/domain/repositories/restaurant_repository.dart';

class DeleteRestaurant extends UseCase<void,DeleteRestaurantParams>{
  final RestaurantRepository restaurantRepository;

  DeleteRestaurant({required this.restaurantRepository});

  @override
  Future<Either<Failure, void>> call(DeleteRestaurantParams params) async{
    return await restaurantRepository.deleteRestaurant(params.id);
  }
}
class DeleteRestaurantParams {
  final int id;
  DeleteRestaurantParams({
    required this.id
  });
}