import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';

class DeleteOrderItem extends UseCase<void,DeleteOrderItemParams>{
  final OrderRepository orderRepository ;
  DeleteOrderItem ({
    required this.orderRepository
  });

  @override
  Future<Either<Failure, void>> call(DeleteOrderItemParams params) async{
    return await orderRepository.deleteOrderItem(params.orderItemId);
  }
}
class DeleteOrderItemParams {
  final int orderItemId;

  const DeleteOrderItemParams({
    required this.orderItemId
  });
}