import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';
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
        restaurantType: parseEnum(RestaurantType.values, json['restaurantType'], orElse: RestaurantType.RESTAURANT),
        phoneNumber: json['phoneNumber'],
        email: json['email'],
        status: parseEnum(RestaurantRequestStatus.values, json['status'], orElse: RestaurantRequestStatus.PENDING),
        createdAt: DateTime.parse(json['createdAt'] ?? json['updatedAt'])
    );
  }
}