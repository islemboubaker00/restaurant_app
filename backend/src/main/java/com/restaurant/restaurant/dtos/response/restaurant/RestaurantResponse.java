package com.restaurant.restaurant.dtos.response.restaurant;

import com.restaurant.restaurant.enums.RestaurantType;

public record RestaurantResponse(
    Long id,
    String name,
    RestaurantType restaurantType,
    String address,
    String phoneNumber,
    String email,
    String imageUrl
) {}