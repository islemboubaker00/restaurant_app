package com.restaurant.restaurant.dtos.request.restaurant;

import com.restaurant.restaurant.enums.RestaurantRequestStatus;
import jakarta.validation.constraints.NotNull;

public record UpdateRestaurantRequestStatusRequest(
        @NotNull(message = "Request status is required")
        RestaurantRequestStatus status
) {
}
