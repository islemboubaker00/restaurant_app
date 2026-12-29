import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_item.dart';

import '../../domain/usecases/get_order_items_by_order_id.dart';
import '../providers/order_provider.dart';

class ListOrderItemsNotifier extends AsyncNotifier<List<OrderItem>>{
  @override
  FutureOr<List<OrderItem>> build() {
    return [];
  }

  Future<void> getOrderItemsByOrderId(int orderId)async{
    state = const AsyncLoading();
    final getOrderItemsByOrderId = ref.read(getOrderItemsByOrderIdProvider);
    final result = await getOrderItemsByOrderId(
        GetOrderItemsByOrderIdParams(orderId: orderId)
    );
    result.fold(
            (failure){
          state = AsyncError(failure, StackTrace.current);
        }, (orders){
      state = AsyncData(orders);
    });
  }
}