package com.restaurant.restaurant.dtos.response.conversation;

import java.time.LocalDateTime;

public record UserConversationSammaryResponse(
    Long conversationId,
    Long restaurantId,
    String restaurantName,
    String lastMessage,
    LocalDateTime lastMessageAt
) {

    
}
