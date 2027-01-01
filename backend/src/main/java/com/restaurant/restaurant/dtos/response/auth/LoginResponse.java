package com.restaurant.restaurant.dtos.response.auth;
import com.restaurant.restaurant.dtos.response.user.UserResponse;

public record LoginResponse(
        String token,
        UserResponse userResponse
) {
}