package com.restaurant.restaurant.dtos.request.order;

import com.restaurant.restaurant.enums.OrderStatus;
import jakarta.validation.constraints.NotNull;

public record UpdateOrderStatusRequest (
        @NotNull(message = "Order status is required")
        OrderStatus status
){ }
