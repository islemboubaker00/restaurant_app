package com.restaurant.restaurant.repositories.menuRepositories;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

import com.restaurant.restaurant.models.menuModels.MenuCategoryModel;

import java.util.Optional;

public interface MenuCategoryRepository extends JpaRepository<MenuCategoryModel, Long> {
    Optional<MenuCategoryModel> findMenuCategoryByName(String name);
    boolean existsByNameAndRestaurantId(String name, Long restaurantId);
    List<MenuCategoryModel> findByRestaurantId(Long restaurantId);
}
