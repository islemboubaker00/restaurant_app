package com.restaurant.restaurant.services;

import com.restaurant.restaurant.dtos.request.menu.CreateMenuCategoryRequest;
import com.restaurant.restaurant.dtos.request.menu.CreateMenuItemRequest;
import com.restaurant.restaurant.dtos.request.menu.UpdateMenuCategoryRequest;
import com.restaurant.restaurant.dtos.request.menu.UpdateMenuItemRequest;
import com.restaurant.restaurant.dtos.response.menu.MenuCategoryResponse;
import com.restaurant.restaurant.dtos.response.menu.MenuItemResponse;

import java.util.List;

public interface MenuService {
    MenuCategoryResponse createMenuCategory(CreateMenuCategoryRequest createMenuCategoryRequest);
    MenuItemResponse createMenuItem(CreateMenuItemRequest createMenuItemRequest);
    MenuCategoryResponse getMenuCategoryById(Long Id);
    List<MenuCategoryResponse> getAllMenuCategories();
    List<MenuCategoryResponse> getMenuCategoriesByRestaurantId(Long restaurantId);
    MenuItemResponse getMenuItemById(Long Id);
    List<MenuItemResponse> getMenuItemsByCategoryId(Long Id);
    MenuCategoryResponse updateMenuCategory(Long id, UpdateMenuCategoryRequest updateMenuCategoryRequest);
    MenuItemResponse updateMenuItem(Long id, UpdateMenuItemRequest updateMenuItemRequest);
    void deleteMenuCategory(Long Id);
    void deleteMenuItem(Long Id);
}
