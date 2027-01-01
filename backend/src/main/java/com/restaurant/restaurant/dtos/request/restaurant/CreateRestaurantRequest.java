package com.restaurant.restaurant.dtos.request.restaurant;

import jakarta.validation.constraints.NotNull;
import com.restaurant.restaurant.enums.RestaurantType;
import jakarta.validation.constraints.NotBlank;


public record CreateRestaurantRequest(
        @NotBlank(message = "Restaurant name is required")
        String name,

        @NotBlank(message = "Description is required")
        String description,

        @NotNull(message = "Restaurant type required")
        RestaurantType restaurantType,

        @NotBlank(message = "Address is required")
        String address,

        @NotBlank(message = "Phone number is required")
        String phoneNumber,

        @NotBlank(message = "Email is required")
        String email,

        String imageUrl
) {}