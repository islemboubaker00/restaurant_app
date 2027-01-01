package com.restaurant.restaurant.dtos.response.dashboard;

import java.time.LocalDateTime;

public record ConversationSummaryResponse(
        Long id,
        Long restaurantId,
        String restaurantName,
        String lastMessage,
        LocalDateTime lastMessageAt,
        LocalDateTime readAt
) {}
