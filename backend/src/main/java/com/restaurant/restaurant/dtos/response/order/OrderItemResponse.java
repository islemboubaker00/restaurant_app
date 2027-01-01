package com.restaurant.restaurant.dtos.response.order;

import java.math.BigDecimal;

public record OrderItemResponse(
        Long id,
        Long itemId,
        String name,
        Integer quantity,
        BigDecimal price
) {}