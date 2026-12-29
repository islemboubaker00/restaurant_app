import 'package:equatable/equatable.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';

import '../../../restaurant/domain/entities/restaurant_type.dart';

class RestaurantRequest extends Equatable{
  final int id;
  final String name;
  final String description;
  final String address;
  final RestaurantType restaurantType;
  final String phoneNumber;
  final String email;
  final RestaurantRequestStatus status;
  final DateTime createdAt;

  const RestaurantRequest({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.restaurantType,
    required this.phoneNumber,
    required this.email,
    required this.status,
    required this.createdAt
  });
  
  @override
  List<Object?> get props => [
    id,
    name,
    description,
    address,
    restaurantType,
    phoneNumber,
    email,
    status,
    createdAt
  ];
}