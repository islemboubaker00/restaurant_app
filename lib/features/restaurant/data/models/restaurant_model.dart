import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';

class RestaurantModel extends Restaurant {
  const RestaurantModel({
    required super.id,
    required super.name,
    required super.restaurantType,
    required super.address,
    required super.phoneNumber,
    required super.email,
    super.imageUrl
  });

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      id: json['id'],
      name: json['name'],
      restaurantType: RestaurantType.values
          .firstWhere((type)=> type.name.toLowerCase()==json['restaurantType'].toLowerCase(),
            orElse: () => RestaurantType.RESTAURANT),
      address: json['address'],
      phoneNumber: json['phoneNumber'],
      email: json['email'],
      imageUrl: json['imageUrl'] as String?
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'restaurantType': restaurantType.name,
      'address': address,
      'phoneNumber': phoneNumber,
      'email': email,
      'imageUrl': imageUrl
    };
  }
}
