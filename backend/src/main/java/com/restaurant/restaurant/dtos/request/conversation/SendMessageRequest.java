package com.restaurant.restaurant.dtos.request.conversation;

import jakarta.validation.constraints.NotNull;
import org.springframework.format.annotation.DateTimeFormat;

import java.util.Date;

public record SendMessageRequest(
    @NotNull(message = "Message is required")
    String message,
    @NotNull(message = "Conversation ID is required")
    Long conversationId
) {

}
