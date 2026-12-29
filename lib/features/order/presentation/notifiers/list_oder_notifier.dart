import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_entity.dart';
import '../providers/order_provider.dart';

class ListOrderNotifier extends AsyncNotifier<List<OrderEntity>>{
  @override
  FutureOr<List<OrderEntity>> build() {
    return [];
  }
  Future<void> getAllOrders()async{
    state = const AsyncLoading();
    final getAllOrders = ref.read(getAllOrdersProvider);
    final result = await getAllOrders(NoParams());
    result.fold(
        (failure){
          state = AsyncError(failure, StackTrace.current);
        }, (orders){
          state = AsyncData(orders);
    });
  }
}