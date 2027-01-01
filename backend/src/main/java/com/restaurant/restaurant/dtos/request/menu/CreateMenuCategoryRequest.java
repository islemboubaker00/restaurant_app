package com.restaurant.restaurant.dtos.request.menu;

import jakarta.validation.constraints.NotBlank;

public record CreateMenuCategoryRequest(
    @NotBlank(message = "Name is required")
    String name,
    String description
) {
    
}
