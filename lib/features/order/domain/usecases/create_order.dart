import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';

import '../entities/order_entity.dart';
import '../entities/order_item.dart';

class CreateOrder extends UseCase<OrderEntity,CreateOrderParams>{
  final OrderRepository orderRepository ;

  CreateOrder ({
    required this.orderRepository
  });

  @override
  Future<Either<Failure, OrderEntity>> call(CreateOrderParams params) async{
    return await orderRepository.createOrder(params.orderItems, params.restaurantId, params.description);
  }

}
class CreateOrderParams {
  final List<OrderItem> orderItems;
  final int restaurantId;
  final String description;

  const CreateOrderParams({
    required this.orderItems,
    required this.restaurantId,
    required this.description
  });
}