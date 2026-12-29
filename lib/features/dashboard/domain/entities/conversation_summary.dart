import 'package:equatable/equatable.dart';

class ConversationSummary extends Equatable{
  final int conversationId;
  final int restaurantId;
  final String restaurantName;
  final String lastMessage;
  final DateTime lastMessageAt;
  final DateTime? readAt;

  const ConversationSummary({
    required this.conversationId,
    required this.restaurantId,
    required this.restaurantName,
    required this.lastMessage,
    required this.lastMessageAt,
    required this.readAt
  });

  @override
  List<Object?> get props => [
    conversationId,
    restaurantId,
    restaurantName,
    lastMessage,
    lastMessageAt,
    readAt
  ];

}