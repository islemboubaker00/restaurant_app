package com.restaurant.restaurant.dtos.response.restaurant;

import com.restaurant.restaurant.enums.RestaurantRequestStatus;
import com.restaurant.restaurant.enums.RestaurantType;

import java.time.LocalDateTime;

public record RestaurantRequestResponse(
        Long id,
        Long userId,
        String name,
        String description,
        String address,
        RestaurantType restaurantType,
        String phoneNumber,
        String email,
        RestaurantRequestStatus status,
        LocalDateTime createdAt,
        LocalDateTime updatedAt
) {
}