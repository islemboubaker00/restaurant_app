package com.restaurant.restaurant.dtos.request.restaurant;
import jakarta.validation.constraints.NotNull;
import com.restaurant.restaurant.enums.RestaurantType;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record UpdateRestaurantRequest(
    @NotBlank(message = "Restaurant name is required")
    String name,
    @NotBlank(message = "Restaurant address is required") 
    String address,
    @NotNull(message = "Restaurant type required")
    RestaurantType restaurantType,
    @NotBlank(message = "Restaurant phone number is required")
    @Size(min = 8, message = "Phone number must be at least 8 characters")
    String phoneNumber,
    @Email(message = "Invalid email format")
    @NotBlank(message = "Restaurant email is required")
    String email,
    String imageUrl
) {}