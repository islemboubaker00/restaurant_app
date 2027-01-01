package com.restaurant.restaurant.dtos.request.user;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;

public record UpdateUserRequest(
    @NotBlank(message = "Username is required")
    String username,
    @Email(message = "Invalid email format")
    @NotBlank(message = "Email is required")    
    String email,
    @NotBlank(message = "Password is required")
    String password,
    @NotBlank(message = "Phone number is required")
    String phoneNumber
) {}
