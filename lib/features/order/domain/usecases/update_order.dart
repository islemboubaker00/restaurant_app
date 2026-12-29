import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';

import '../entities/order_entity.dart';
import '../entities/order_item.dart';

class UpdateOrder extends UseCase<OrderEntity,UpdateOrderParams>{
  final OrderRepository orderRepository ;
  UpdateOrder ({
    required this.orderRepository
  });

  @override
  Future<Either<Failure, OrderEntity>> call(UpdateOrderParams params) async{
    return await orderRepository.updateOrder(params.orderId, params.orderItems, params.description);
  }
}
class UpdateOrderParams {
  final int orderId;
  final List<OrderItem> orderItems;
  final String description;

  const UpdateOrderParams({
    required this.orderId,
    required this.orderItems,
    required this.description
  });
}