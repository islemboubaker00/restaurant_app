import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_item.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';

class GetOrderItemsByOrderId extends UseCase<List<OrderItem>,GetOrderItemsByOrderIdParams>{
  final OrderRepository orderRepository ;
  GetOrderItemsByOrderId ({
    required this.orderRepository
  });

  @override
  Future<Either<Failure, List<OrderItem>>> call(GetOrderItemsByOrderIdParams params) async{
    return await orderRepository.getOrderItemsByOrderId(params.orderId);
  }
}
class GetOrderItemsByOrderIdParams {
  final int orderId;

  const GetOrderItemsByOrderIdParams({
    required this.orderId,
  });
}