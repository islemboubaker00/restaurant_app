import 'package:equatable/equatable.dart';

import '../../../order/domain/entities/order_status.dart';

class OrderSummary extends Equatable{
  final int orderId;
  final int restaurantId;
  final String restaurantName;
  final OrderStatus orderStatus;
  final double totalPrice;
  final DateTime createdAt;

  const OrderSummary({
    required this.orderId,
    required this.restaurantId,
    required this.restaurantName,
    required this.orderStatus,
    required this.totalPrice,
    required this.createdAt
  });


  @override
  List<Object?> get props => [
    orderId,
    restaurantId,
    restaurantName,
    orderStatus,
    totalPrice,
    createdAt
  ];

}