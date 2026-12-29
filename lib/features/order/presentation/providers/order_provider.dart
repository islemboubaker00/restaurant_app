import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/core_providers.dart';
import 'package:reestaurant_app/features/order/data/datasources/order_remote_data_source.dart';
import 'package:reestaurant_app/features/order/data/repositoriesImpl/order_repository_impl.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_entity.dart';
import 'package:reestaurant_app/features/order/domain/repositories/order_repository.dart';
import 'package:reestaurant_app/features/order/domain/usecases/create_order.dart';
import 'package:reestaurant_app/features/order/domain/usecases/delete_order.dart';
import 'package:reestaurant_app/features/order/domain/usecases/get_all_orders.dart';
import 'package:reestaurant_app/features/order/domain/usecases/get_order_by_id.dart';
import 'package:reestaurant_app/features/order/domain/usecases/get_order_items_by_order_id.dart';
import 'package:reestaurant_app/features/order/domain/usecases/update_order.dart';
import 'package:reestaurant_app/features/order/domain/usecases/update_order_status.dart';
import 'package:reestaurant_app/features/order/presentation/notifiers/order_notifier.dart';

import '../../domain/usecases/delete_order_item.dart';
import '../notifiers/list_oder_notifier.dart';

final orderProvider = AsyncNotifierProvider<OrderNotifier,OrderEntity?>(
  OrderNotifier.new
);
final listOrderProvider = AsyncNotifierProvider<ListOrderNotifier,List<OrderEntity>>(
  ListOrderNotifier.new
);
final orderRemoteDataSourceProvider = Provider<OrderRemoteDataSource>(
    (ref){
      return OrderRemoteDataSourceImpl(secureStorage: ref.watch(secureStorageProvider));
    }
);
final orderRepositoryProvider = Provider<OrderRepository>(
    (ref){
      return OrderRepositoryImpl(orderRemoteDataSource: ref.watch(orderRemoteDataSourceProvider), networkInfo: ref.watch(networkInfoProvider));
    }
);
final createOrderProvider = Provider<CreateOrder>(
    (ref){
      return CreateOrder(orderRepository: ref.watch(orderRepositoryProvider));
    }
);
final deleteOrderProvider = Provider<DeleteOrder>(
    (ref){
      return DeleteOrder(orderRepository: ref.watch(orderRepositoryProvider));
    }
);
final deleteOrderItemProvider = Provider<DeleteOrderItem>(
    (ref){
      return DeleteOrderItem(orderRepository: ref.watch(orderRepositoryProvider));
    }
);
final getAllOrdersProvider = Provider<GetAllOrders>(
    (ref){
      return GetAllOrders(orderRepository: ref.watch(orderRepositoryProvider));
    }
);
final getOrderByIdProvider = Provider<GetOrderById>(
    (ref){
      return GetOrderById(orderRepository: ref.watch(orderRepositoryProvider));
    }
);
final getOrderItemsByOrderIdProvider = Provider<GetOrderItemsByOrderId>(
    (ref){
      return GetOrderItemsByOrderId(orderRepository: ref.watch(orderRepositoryProvider));
    }
);
final updateOrderProvider = Provider<UpdateOrder>(
    (ref){
      return UpdateOrder(orderRepository: ref.watch(orderRepositoryProvider));
    }
);
final updateOrderStatusProvider = Provider<UpdateOrderStatus>(
    (ref){
      return UpdateOrderStatus(orderRepository: ref.watch(orderRepositoryProvider));
    }
);