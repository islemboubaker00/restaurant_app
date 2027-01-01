package com.restaurant.restaurant.dtos.request.auth;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record RegisterRequest (
    @NotBlank(message = "Username is required")
    String userName,
    @Email(message = "Invalid email format")
    @NotBlank(message = "Email is required")
    String email, 
    @NotBlank(message = "Password is required")
    @Size(min = 8, message = "Password must be at least 8 characters long")
    String password,
    @NotBlank(message = "Number is required")
    String number

) {}