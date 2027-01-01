package com.restaurant.restaurant.dtos.response.conversation;

import java.util.List;

public record ConversationDetailsResponse(
    Long conversationId,
    Long restaurantId,
    String restaurantName,
    List<MessageResponse> messages
) {
    
}
