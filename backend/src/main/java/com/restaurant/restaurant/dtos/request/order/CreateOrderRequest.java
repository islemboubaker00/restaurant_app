package com.restaurant.restaurant.dtos.request.order;
import jakarta.validation.Valid;
import java.util.List;

import jakarta.validation.constraints.NotNull;

public record CreateOrderRequest(
    @NotNull(message = "Order items are required")
    @Valid
    List<CreateOrderItemRequest> orderItems,
    @NotNull(message = "Restaurant ID is required")
    Long restaurantId,
    String description
) {}