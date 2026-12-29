import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_item.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_status.dart';

import '../entities/order_entity.dart';

abstract class OrderRepository {
  Future<Either<Failure, OrderEntity>> createOrder(
    List<OrderItem> orderItems,
    int restaurantId,
    String description,
  );
  Future<Either<Failure, OrderEntity>> updateOrder(
    int orderId,
    List<OrderItem> orderItems,
    String description,
  );
  Future<Either<Failure, OrderEntity>> getOrderById(int orderId);

  Future<Either<Failure, List<OrderEntity>>> getAllOrders();

  Future<Either<Failure, OrderEntity>> updateOrderStatus(
    int orderId,
    OrderStatus orderStatus,
  );
  Future<Either<Failure, List<OrderItem>>> getOrderItemsByOrderId(int orderId);
  Future<Either<Failure, void>> deleteOrder(int orderId);
  Future<Either<Failure, void>> deleteOrderItem(int orderItemId);
}
