package com.restaurant.restaurant.controllers;

import com.restaurant.restaurant.dtos.request.menu.CreateMenuCategoryRequest;
import com.restaurant.restaurant.dtos.request.menu.CreateMenuItemRequest;
import com.restaurant.restaurant.dtos.request.menu.UpdateMenuCategoryRequest;
import com.restaurant.restaurant.dtos.request.menu.UpdateMenuItemRequest;
import com.restaurant.restaurant.dtos.response.menu.MenuCategoryResponse;
import com.restaurant.restaurant.dtos.response.menu.MenuItemResponse;
import com.restaurant.restaurant.services.MenuService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/menu")
@RequiredArgsConstructor
public class MenuController {


    private final MenuService menuService;
    @PostMapping("/categories")
    public ResponseEntity<MenuCategoryResponse> createMenuCategory(
            @Valid @RequestBody CreateMenuCategoryRequest request
    ) {
        return ResponseEntity.ok(
                menuService.createMenuCategory(request)
        );
    }

    @GetMapping("/categories/{id}")
    public ResponseEntity<MenuCategoryResponse> getMenuCategoryById(
            @PathVariable Long id
    ) {
        return ResponseEntity.ok(
                menuService.getMenuCategoryById(id)
        );
    }

    @GetMapping("/categories")
    public ResponseEntity<List<MenuCategoryResponse>> getAllMenuCategories(
            @RequestParam(required = false) Long restaurantId
    ) {
        if (restaurantId != null) {
            return ResponseEntity.ok(
                    menuService.getMenuCategoriesByRestaurantId(restaurantId)
            );
        }
        return ResponseEntity.ok(
                menuService.getAllMenuCategories()
        );
    }

    @PutMapping("/categories/{id}")
    public ResponseEntity<MenuCategoryResponse> updateMenuCategory(
            @PathVariable Long id,
            @Valid @RequestBody UpdateMenuCategoryRequest request
    ) {
        return ResponseEntity.ok(
                menuService.updateMenuCategory(id, request)
        );
    }

    @DeleteMapping("/categories/{id}")
    public ResponseEntity<Void> deleteMenuCategory(
            @PathVariable Long id
    ) {
        menuService.deleteMenuCategory(id);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/items")
    public ResponseEntity<MenuItemResponse> createMenuItem(
            @Valid @RequestBody CreateMenuItemRequest request
    ) {
        return ResponseEntity.ok(
                menuService.createMenuItem(request)
        );
    }

    @GetMapping("/items/{id}")
    public ResponseEntity<MenuItemResponse> getMenuItemById(
            @PathVariable Long id
    ) {
        return ResponseEntity.ok(
                menuService.getMenuItemById(id)
        );
    }

    @GetMapping("/categories/{id}/items")
    public ResponseEntity<List<MenuItemResponse>> getMenuItemsByCategoryId(
            @PathVariable Long id
    ) {
        return ResponseEntity.ok(
                menuService.getMenuItemsByCategoryId(id)
        );
    }

    @PutMapping("/items/{id}")
    public ResponseEntity<MenuItemResponse> updateMenuItem(
            @PathVariable Long id,
            @Valid @RequestBody UpdateMenuItemRequest request
    ) {
        return ResponseEntity.ok(
                menuService.updateMenuItem(id, request)
        );
    }

    @DeleteMapping("/items/{id}")
    public ResponseEntity<Void> deleteMenuItem(
            @PathVariable Long id
    ) {
        menuService.deleteMenuItem(id);
        return ResponseEntity.noContent().build();
    }
}