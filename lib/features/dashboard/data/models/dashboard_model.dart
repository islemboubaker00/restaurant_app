import 'package:reestaurant_app/features/auth/data/models/user_model.dart';
import 'package:reestaurant_app/features/dashboard/data/models/conversation_summary_model.dart';
import 'package:reestaurant_app/features/dashboard/data/models/reservation_summary_model.dart';

import '../../domain/entities/dashboard.dart';
import 'order_summary_model.dart';

class DashboardModel extends Dashboard{
  const DashboardModel({
    required super.user,
    required super.reservations,
    required super.orders,
    required super.conversations
  });
  factory DashboardModel.fromJson(Map<String,dynamic> json){
    return DashboardModel(
        user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
        reservations: (json['upcomingReservations'] as List)
            .map((e)=> ReservationSummaryModel.fromJson(e)).toList(),
        orders: (json['activeOrders'] as List)
            .map((e)=> OrderSummaryModel.fromJson(e)).toList(),
        conversations: (json['recentConversations'] as List)
            .map((e) => ConversationSummaryModel.fromJson(e)).toList()
    );
  }
}