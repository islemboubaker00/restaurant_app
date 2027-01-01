package com.restaurant.restaurant.dtos.response.menu;

import java.util.List;

public record MenuCategoryResponse(
    Long id,
    String name,
    String description,
    List<MenuItemResponse> menuItems
) {}