import 'package:equatable/equatable.dart';
import 'package:reestaurant_app/features/auth/domain/entities/role.dart';

import '../../../restaurant/domain/entities/restaurant.dart';
import '../../../restaurant_request/domain/entities/restaurant_request.dart';

class User extends Equatable{
  final int id;
  final String name;
  final String email;
  final String phone;
  final Role role;
  final RestaurantRequest? restaurantRequest;
  final Restaurant? restaurant;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.restaurantRequest,
    this.restaurant
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    role,
    restaurantRequest,
    restaurant
  ];
}