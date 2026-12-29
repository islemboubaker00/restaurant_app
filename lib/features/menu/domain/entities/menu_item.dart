import 'dart:ffi';
import 'package:equatable/equatable.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_item.dart';

class MenuItem extends Equatable{
  final int id;
  final String name;
  final String description;
  final Long price;
  final String? imageUrl;
  final bool isAvailable;
  final List<OrderItem> orderItems;

  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.imageUrl,
    required this.isAvailable,
    required this.orderItems
  });

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    price,
    imageUrl,
    isAvailable,
    orderItems
  ];
}