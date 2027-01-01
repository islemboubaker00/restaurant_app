package com.restaurant.restaurant.dtos.request.order;
import jakarta.validation.Valid;
import java.util.List;

import jakarta.validation.constraints.NotNull;

public record UpdateOrderRequest (
    @NotNull(message = "Order items are required")
    @Valid
    List<CreateOrderItemRequest> orderItems,
    String description
) {

}
