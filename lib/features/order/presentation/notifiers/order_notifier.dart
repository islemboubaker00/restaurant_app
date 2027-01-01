import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_entity.dart';
import 'package:reestaurant_app/features/order/domain/usecases/create_order.dart';
import 'package:reestaurant_app/features/order/domain/usecases/delete_order.dart';
import 'package:reestaurant_app/features/order/domain/usecases/delete_order_item.dart';
import 'package:reestaurant_app/features/order/domain/usecases/get_order_by_id.dart';
import 'package:reestaurant_app/features/order/domain/usecases/update_order_status.dart';
import 'package:reestaurant_app/features/order/presentation/providers/order_provider.dart';

import '../../domain/entities/order_item.dart';
import '../../domain/entities/order_status.dart';
import '../../domain/usecases/update_order.dart';

class OrderNotifier extends AsyncNotifier<OrderEntity?>{
  @override
  FutureOr<OrderEntity?> build() {
    return null;
  }
  Future<void> createOrder(
      List<OrderItem> orderItems,
      int restaurantId,
      String description,
      )async{
    state = const AsyncLoading();
    final createOrder = ref.read(createOrderProvider);
    final result = await createOrder(CreateOrderParams(
        orderItems: orderItems,
        restaurantId: restaurantId,
        description: description
    ));
    result.fold(
        (failure){
          state = AsyncError(failure, StackTrace.current);
        }, (order){
          state = AsyncData(order);
    });
  }

  Future<void> updateOrder(
      int orderId,
      List<OrderItem> orderItems,
      String description,
      )async{
    state = const AsyncLoading();
    final updateOrder = ref.read(updateOrderProvider);
    final result = await updateOrder(UpdateOrderParams(
        orderId: orderId,
        orderItems: orderItems,
        description: description
    ));
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        }, (order){
      state = AsyncData(order);
    });
  }

  Future<void> getOrderById(int orderId)async{
    state = const AsyncLoading();
    final getOrderById= ref.read(getOrderByIdProvider);
    final result = await getOrderById(GetOrderByIdParams(orderId: orderId));
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        }, (order){
      state = AsyncData(order);
    });
  }

  Future<void> updateOrderStatus(
      int orderId,
      OrderStatus orderStatus,
      )async{
    state = const AsyncLoading();
    final updateOrderStatus = ref.read(updateOrderStatusProvider);
    final result = await updateOrderStatus(UpdateOrderStatusParams(
        orderId: orderId,
        orderStatus: orderStatus
    ));
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        }, (order){
      state = AsyncData(order);
    });
  }

  Future<void> deleteOrder(int orderId)async{
    state = const AsyncLoading();
    final deleteOrder = ref.read(deleteOrderProvider);
    final result = await deleteOrder(DeleteOrderParams(orderId: orderId));
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        }, (_){
          state = const AsyncData(null);
        });
  }

  Future<void> deleteOrderItem(int orderItemId)async{
    state = const AsyncLoading();
    final deleteOrderItem = ref.read(deleteOrderItemProvider);
    final result = await deleteOrderItem(
        DeleteOrderItemParams(orderItemId: orderItemId)
    );
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        }, (_){
          state = const AsyncData(null);
        });
  }
}