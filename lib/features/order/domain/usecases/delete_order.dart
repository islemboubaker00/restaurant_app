import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';

class DeleteOrder extends UseCase<void,DeleteOrderParams>{
  final OrderRepository orderRepository ;
  DeleteOrder ({
    required this.orderRepository
  });

  @override
  Future<Either<Failure, void>> call(DeleteOrderParams params) async{
    return await orderRepository.deleteOrder(params.orderId);
  }
}
class DeleteOrderParams {
  final int orderId;

  const DeleteOrderParams({
    required this.orderId
  });
}