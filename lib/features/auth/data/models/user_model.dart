import 'package:reestaurant_app/features/auth/domain/entities/user.dart';
import 'package:reestaurant_app/features/restaurant/data/models/restaurant_model.dart';

import '../../../restaurant_request/data/models/restaurant_request_model.dart';
import '../../domain/entities/role.dart';

class UserModel extends User{
  const UserModel({
        required super.id,
        required super.name,
        required super.email,
        required super.phone,
        required super.role,
        super.restaurantRequest,
        super.restaurant
      });
  factory UserModel.fromJson(Map<String, dynamic> json){
    return UserModel(
        id: json['id'],
        name: json['username'],
        email: json['email'],
        phone: json['phoneNumber'],
        role: Role.values.firstWhere(
                (role) => role.name.toLowerCase() == json['userRole'].toLowerCase(),
            orElse: () => Role.CUSTOMER),
        restaurantRequest: json['restaurantRequest'] == null ? null : RestaurantRequestModel.fromJson(json['restaurantRequest']),
        restaurant: json['restaurant'] == null ? null : RestaurantModel.fromJson(json['restaurant'])
    );
  }
  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'username': name,
      'email': email,
      'phoneNumber': phone,
      'userRole': role.name

    };
  }
}