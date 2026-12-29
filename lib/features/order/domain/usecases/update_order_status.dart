import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_status.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';
import '../entities/order_entity.dart';

class UpdateOrderStatus extends UseCase<OrderEntity,UpdateOrderStatusParams>{
  final OrderRepository orderRepository ;
  UpdateOrderStatus ({
    required this.orderRepository
  });

  @override
  Future<Either<Failure, OrderEntity>> call(UpdateOrderStatusParams params) async{
    return await orderRepository.updateOrderStatus(params.orderId, params.orderStatus);
  }
}
class UpdateOrderStatusParams {
  final int orderId;
  final OrderStatus orderStatus;

  const UpdateOrderStatusParams({
    required this.orderId,
    required this.orderStatus
  });
}