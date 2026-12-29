import 'package:equatable/equatable.dart';
import 'package:reestaurant_app/features/auth/domain/entities/user.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/reservation_summary.dart';

import 'conversation_summary.dart';
import 'order_summary.dart';

class Dashboard extends Equatable{
  final User user;
  // reservations
  final List<ReservationSummary> reservations;
  // orders
  final List<OrderSummary> orders;
  // conversations
  final List<ConversationSummary> conversations;
  const Dashboard({
    required this.user,
    required this.reservations,
    required this.orders,
    required this.conversations
  });
  @override
  List<Object?> get props => [
    user,
    reservations,
    orders,
    conversations
  ];
}