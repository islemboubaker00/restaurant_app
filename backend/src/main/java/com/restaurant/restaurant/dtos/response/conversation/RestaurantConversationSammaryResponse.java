package com.restaurant.restaurant.dtos.response.conversation;

import java.time.LocalDateTime;

public record RestaurantConversationSammaryResponse(
        Long conversationId,
        Long userId,
        String userName,
        String lastMessage,
        LocalDateTime lastMessageAt
) {
}
