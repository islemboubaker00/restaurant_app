import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_entity.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';

class GetOrderById extends UseCase<OrderEntity,GetOrderByIdParams>{
  final OrderRepository orderRepository ;
  GetOrderById ({
    required this.orderRepository
  });

  @override
  Future<Either<Failure, OrderEntity>> call(GetOrderByIdParams params) async{
    return await orderRepository.getOrderById(params.orderId);
  }
}
class GetOrderByIdParams {
  final int orderId;

  const GetOrderByIdParams({
    required this.orderId,
  });
}