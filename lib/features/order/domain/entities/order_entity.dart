import 'dart:ffi';

import 'package:equatable/equatable.dart';

import 'order_item.dart';
import 'order_status.dart';

class OrderEntity extends Equatable {
  final Long orderId;
  final List<OrderItem> orderItems;
  final Long restaurantId;
  final String restaurantName;
  final DateTime updatedAt;
  final String description;
  final OrderStatus orderStatus;
  final int totalPrice;

  const OrderEntity({
    required this.orderId,
    required this.orderItems,
    required this.restaurantId,
    required this.restaurantName,
    required this.updatedAt,
    required this.description,
    required this.orderStatus,
    required this.totalPrice,
  });

  @override
  List<Object?> get props => [
    orderId,
    orderItems,
    restaurantId,
    restaurantName,
    updatedAt,
    description,
    orderStatus,
    totalPrice,
  ];
}
