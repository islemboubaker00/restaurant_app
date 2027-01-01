package com.restaurant.restaurant.dtos.request.conversation;

public record StartConversationRequest(
        Long restaurantId,
        String message
) {
}
