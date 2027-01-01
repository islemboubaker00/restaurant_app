import 'package:reestaurant_app/features/dashboard/domain/entities/conversation_summary.dart';

class ConversationSummaryModel extends ConversationSummary{
  const ConversationSummaryModel({
    required super.conversationId,
    required super.restaurantId,
    required super.restaurantName,
    required super.lastMessage,
    required super.lastMessageAt,
    required super.readAt
  });
  factory ConversationSummaryModel.fromJson(Map<String,dynamic> json){
    return ConversationSummaryModel(
        conversationId: json['id'],
        restaurantId: json['restaurantId'],
        restaurantName: json['restaurantName'],
        lastMessage: json['lastMessage'],
        lastMessageAt: DateTime.parse(json['lastMessageAt']),
        readAt: json['readAt'] == null ? null : DateTime.parse(json['readAt'])
    );
  }

}
