import '../../../reservation/domain/entities/reservation_status.dart';
import '../../domain/entities/reservation_summary.dart';

class ReservationSummaryModel extends ReservationSummary{
  const ReservationSummaryModel({
    required super.reservationId,
    required super.restaurantId,
    required super.restaurantName,
    required super.date,
    required super.peopleCount,
    required super.reservationStatus
  });
  factory ReservationSummaryModel.fromJson(Map<String,dynamic>json){
    return ReservationSummaryModel(
        reservationId: json['id'],
        restaurantId: json['restaurantId'],
        restaurantName: json['restaurantName'],
        date: DateTime.parse(json['date']),
        peopleCount: json['peopleCount'],
        reservationStatus: ReservationStatus.values.firstWhere(
                (reservationStatus) =>
                reservationStatus.name.toLowerCase() == json['status'].toLowerCase(),
            orElse: () => ReservationStatus.PENDING
        ),
    );
  }
}