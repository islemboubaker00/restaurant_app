package com.restaurant.restaurant.dtos.response.dashboard;

import com.restaurant.restaurant.enums.OrderStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record OrderSummaryResponse(
        Long id,
        Long restaurantId,
        String restaurantName,
        OrderStatus orderStatus,
        BigDecimal totalPrice,
        LocalDateTime createdAt
) {
}
