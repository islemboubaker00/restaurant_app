package com.restaurant.restaurant.dtos.response.order;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

import com.restaurant.restaurant.enums.OrderStatus;

public record OrderResponse(
        Long orderId,
        List<OrderItemResponse> orderItems,
        Long restaurantId,
        String restaurantName,
        LocalDateTime updatedAt,
        String description,
        OrderStatus orderStatus,
        BigDecimal totalPrice
) {}