import 'package:reestaurant_app/features/order/domain/entities/order_item.dart';

class OrderItemModel extends OrderItem{
  const OrderItemModel({
    required super.id,
    required super.name,
    required super.quantity,
    required super.menuItemId,
    required super.price,
  });
  factory OrderItemModel.fromJson (Map<String,dynamic> json){
    return OrderItemModel(
        id: json['id'],
        name: json['name'],
        quantity: json["quantity"],
        menuItemId: json['itemId'],
        price: json['price']
    );
  }
  factory OrderItemModel.fromEntity(OrderItem entity){
    return OrderItemModel(
        id: entity.id,
        name: entity.name,
        quantity: entity.quantity,
        menuItemId: entity.menuItemId,
        price: entity.price
    );
  }
  Map<String,dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'menuItemId': menuItemId,
      'price': price
    };
  }
}