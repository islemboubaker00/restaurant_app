package com.restaurant.restaurant.dtos.response.conversation;

import java.time.LocalDateTime;

public record MessageResponse(
    Long messageId,
    String message,
    String senderName,
    Long senderId,
    LocalDateTime createdAt,
    LocalDateTime readAt
) {
    
}
