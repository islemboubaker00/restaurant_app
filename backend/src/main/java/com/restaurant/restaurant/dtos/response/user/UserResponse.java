package com.restaurant.restaurant.dtos.response.user;

import com.restaurant.restaurant.dtos.response.restaurant.RestaurantRequestResponse;
import com.restaurant.restaurant.dtos.response.restaurant.RestaurantResponse;
import com.restaurant.restaurant.enums.Role;

public record UserResponse(
        Long id,
        String username,
        String email,
        String phoneNumber,
        Role userRole,
        RestaurantRequestResponse restaurantRequest,
        RestaurantResponse restaurant
) {}