package com.restaurant.restaurant.dtos.response.menu;

import java.math.BigDecimal;

public record MenuItemResponse(
        Long id,
        String name,
        String description,
        BigDecimal price,
        boolean isAvailable
){}