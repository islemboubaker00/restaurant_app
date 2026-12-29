import 'package:equatable/equatable.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';

class Restaurant extends Equatable {

  final int id;
  final String name;
  final RestaurantType restaurantType;
  final String address;
  final String phoneNumber;
  final String email;
  final String? imageUrl;

  const Restaurant({
    required this.id,
    required this.name,
    required this.restaurantType,
    required this.address,
    required this.phoneNumber,
    required this.email,
    this.imageUrl
  });

  @override
  List<Object?> get props => [
    id,
    name,
    restaurantType,
    address,
    phoneNumber,
    email,
    imageUrl
  ];


}