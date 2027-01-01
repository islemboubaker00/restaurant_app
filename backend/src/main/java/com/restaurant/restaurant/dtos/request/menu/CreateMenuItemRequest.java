package com.restaurant.restaurant.dtos.request.menu;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;

public record CreateMenuItemRequest(
        @NotNull(message = "Name is required")
        String name,

        String description,

        @NotNull(message = "Price is required")
        @DecimalMin(value = "0.1", message = "Price must be greater than 0")
        BigDecimal price,

        @NotNull(message = "Menu category is required")
        Long menuCategoryId
) {}