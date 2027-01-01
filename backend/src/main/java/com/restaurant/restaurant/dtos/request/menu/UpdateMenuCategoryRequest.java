package com.restaurant.restaurant.dtos.request.menu;

import jakarta.validation.constraints.NotBlank;

public record UpdateMenuCategoryRequest(
    @NotBlank(message = "Menu category name is required")
    String name,
    String description
) {
    
}
