package com.restaurant.restaurant.repositories.menuRepositories;
import com.restaurant.restaurant.models.menuModels.MenuItemModel;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface MenuItemRepository extends JpaRepository<MenuItemModel, Long> {
    boolean existsByNameAndMenuCategoryRestaurantId(String name, Long restaurantId);
    List<MenuItemModel> findAllByMenuCategoryId(Long menuCategoryId);
}
