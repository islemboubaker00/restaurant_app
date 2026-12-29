import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';
import '../entities/order_entity.dart';

class GetAllOrders extends UseCase<List<OrderEntity>,NoParams>{
  final OrderRepository orderRepository ;
  GetAllOrders ({
    required this.orderRepository
  });

  @override
  Future<Either<Failure, List<OrderEntity>>> call(NoParams params) async{
    return await orderRepository.getAllOrders();
  }
}