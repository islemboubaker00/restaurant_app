import 'package:reestaurant_app/features/dashboard/domain/entities/order_summary.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_status.dart';

class OrderSummaryModel extends OrderSummary{
  const OrderSummaryModel({
    required super.orderId,
    required super.restaurantId,
    required super.restaurantName,
    required super.orderStatus,
    required super.totalPrice,
    required super.createdAt
  });
  factory OrderSummaryModel.fromJson(Map<String,dynamic> json){
    return OrderSummaryModel(
        orderId: json['id'],
        restaurantId: json['restaurantId'],
        restaurantName: json['restaurantName'],
        orderStatus: OrderStatus.values.firstWhere(
            (orderStatus) => orderStatus.name.toLowerCase() == json['orderStatus'].toLowerCase(),
          orElse: () => OrderStatus.PENDING
        ),
        totalPrice: (json['totalPrice'] as num).toDouble(),
        createdAt: DateTime.parse(json['createdAt'])
    );
  }
}