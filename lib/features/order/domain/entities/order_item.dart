import 'dart:ffi';
import 'package:equatable/equatable.dart';

class OrderItem extends Equatable{
  final int id;
  final String name;
  final int quantity;
  final int menuItemId;
  final Long price;

  const OrderItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.menuItemId,
    required this.price,
  });

  @override
  List<Object?> get props => [
    id,
    quantity,
    name,
    menuItemId,
    price
  ];
}