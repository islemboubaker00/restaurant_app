import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';

class RestaurantRequestModel extends RestaurantRequest{
  const RestaurantRequestModel({
    required super.id,
    required super.name,
    required super.description,
    required super.address,
    required super.restaurantType,
    required super.phoneNumber,
    required super.email,
    required super.status,
    required super.createdAt
  });
  factory RestaurantRequestModel.fromJson(Map<String,dynamic> json){
    return RestaurantRequestModel(
        id: json['id'],
        name: json['name'],
        description: json['description'],
        address: json['address'],
        restaurantType: json['restaurantType'],
        phoneNumber: json['phoneNumber'],
        email: json['email'],
        status: json['status'],
        createdAt: json['updatedAt']
    );
  }
}