package com.restaurant.restaurant.dtos.request.menu;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;

public record UpdateMenuItemRequest(
    @NotNull(message = "Menu item name is required")
    String name,
    String description,
    @NotNull(message = "Menu item price is required")
    @DecimalMin(value = "0.1", message = "Menu item price must be greater than 0")
    BigDecimal price
) {}
