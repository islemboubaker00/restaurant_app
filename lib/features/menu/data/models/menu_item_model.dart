import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/features/order/data/models/order_item_model.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_item.dart';

class MenuItemModel extends MenuItem {
  const MenuItemModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    super.imageUrl,
    required super.isAvailable,
    required super.orderItems,
  });

  factory MenuItemModel.fromJson(Map<String, dynamic> json) {
    return MenuItemModel(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      price: json['price'],
      imageUrl: json['imageUrl'],
      isAvailable: json['isAvailable'],
      orderItems: parseList(json['orderItems'], OrderItemModel.fromJson),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'isAvailable': isAvailable,
      'orderItems': orderItems,
    };
  }
}
