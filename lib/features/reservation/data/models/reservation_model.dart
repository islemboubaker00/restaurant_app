import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_status.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';

class ReservationModel extends Reservation{
  const ReservationModel({
    required super.id,
    super.userId,
    super.userName,
    super.restaurantId,
    super.restaurantName,
    required super.phoneNumber,
    required super.reservationDate,
    required super.peopleCount,
    required super.status
  });
  factory ReservationModel.fromJson(Map<String, dynamic> json){
    return ReservationModel(
        id: json['id'],
        userId: json['userId'],
        userName: json['userName'],
        restaurantId: json['restaurantId'],
        restaurantName: json['restaurantName'],
        phoneNumber: json['phoneNumber'],
        reservationDate: DateTime.parse(json['reservationDate']),
        peopleCount: json['peopleCount'],
        status: parseEnum(ReservationStatus.values, json['status'], orElse: ReservationStatus.PENDING)
    );
  }
  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'userId':userId,
      'userName':userName,
      'restaurantId':restaurantId,
      'restaurantName':restaurantName,
      'phoneNumber':phoneNumber,
      'reservationDate':reservationDate.toIso8601String(),
      'peopleCount':peopleCount,
      'status':status.name
    };
  }
}