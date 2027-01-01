import 'package:reestaurant_app/features/order/data/models/order_item_model.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_entity.dart';

import '../../domain/entities/order_status.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.orderId,
    required super.orderItems,
    required super.restaurantId,
    required super.restaurantName,
    required super.updatedAt,
    required super.description,
    required super.orderStatus,
    required super.totalPrice,
  });
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['orderId'],
      orderItems: (json['orderItems'] as List)
          .map((e) => OrderItemModel.fromJson(e))
          .toList(),
      restaurantId: json['restaurantId'],
      restaurantName: json['restaurantName'],
      updatedAt: DateTime.parse(json['updatedAt']),
      description: json['description'] ?? '',
      orderStatus: OrderStatus.values.firstWhere(
        (orderStatus) =>
            orderStatus.name.toLowerCase() == json['orderStatus'].toLowerCase(),
        orElse: () => OrderStatus.PENDING,
      ),
      totalPrice: (json['totalPrice'] as num).toDouble(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'orderItems': orderItems,
      'restaurantId': restaurantId,
      'restaurantName': restaurantName,
      'updatedAt': updatedAt.toIso8601String(),
      'description': description,
      'orderStatus': orderStatus.name,
      'totalPrice': totalPrice,
    };
  }
}
