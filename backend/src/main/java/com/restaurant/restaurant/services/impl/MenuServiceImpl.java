package com.restaurant.restaurant.services.impl;

import com.restaurant.restaurant.dtos.request.menu.CreateMenuCategoryRequest;
import com.restaurant.restaurant.dtos.request.menu.CreateMenuItemRequest;
import com.restaurant.restaurant.dtos.request.menu.UpdateMenuCategoryRequest;
import com.restaurant.restaurant.dtos.request.menu.UpdateMenuItemRequest;
import com.restaurant.restaurant.dtos.response.menu.MenuCategoryResponse;
import com.restaurant.restaurant.dtos.response.menu.MenuItemResponse;
import com.restaurant.restaurant.exceptions.ResourceNotFoundException;
import com.restaurant.restaurant.exceptions.UserAlreadyExistsException;
import com.restaurant.restaurant.mappers.MenuItemMapper;
import com.restaurant.restaurant.mappers.MenuMapper;
import com.restaurant.restaurant.models.menuModels.MenuCategoryModel;
import com.restaurant.restaurant.models.menuModels.MenuItemModel;
import com.restaurant.restaurant.models.userModels.RestaurantModel;
import com.restaurant.restaurant.models.userModels.UserModel;
import com.restaurant.restaurant.repositories.RestaurantRepository;
import com.restaurant.restaurant.repositories.UserRepository;
import com.restaurant.restaurant.repositories.menuRepositories.MenuCategoryRepository;
import com.restaurant.restaurant.repositories.menuRepositories.MenuItemRepository;
import com.restaurant.restaurant.security.CurrentUserService;
import com.restaurant.restaurant.services.MenuService;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class MenuServiceImpl implements MenuService {

    private final MenuCategoryRepository menuCategoryRepository;
    private final MenuItemRepository menuItemRepository;
    private final MenuItemMapper menuItemMapper;
    private final MenuMapper menuMapper;
    private final CurrentUserService currentUserService;
    private final UserRepository userRepository;
    private final RestaurantRepository restaurantRepository;


    @Override
    @Transactional
    public MenuCategoryResponse createMenuCategory(
            CreateMenuCategoryRequest request
    ) {

        RestaurantModel restaurant = getCurrentRestaurant();

        if (menuCategoryRepository.existsByNameAndRestaurantId(
                request.name(),
                restaurant.getId()
        )) {
            throw new UserAlreadyExistsException(
                    "Menu category with name "
                            + request.name()
                            + " already exists"
            );
        }

        MenuCategoryModel menuCategory = new MenuCategoryModel();

        menuCategory.setName(request.name());
        menuCategory.setDescription(request.description());
        menuCategory.setRestaurant(restaurant);

        MenuCategoryModel savedCategory =
                menuCategoryRepository.save(menuCategory);

        return menuMapper.toResponse(savedCategory);
    }


    @Override
    @Transactional
    public MenuItemResponse createMenuItem(
            CreateMenuItemRequest request
    ) {

        RestaurantModel restaurant = getCurrentRestaurant();

        if (menuItemRepository.existsByNameAndMenuCategoryRestaurantId(
                request.name(),
                restaurant.getId()
        )) {
            throw new UserAlreadyExistsException(
                    "Menu item with name "
                            + request.name()
                            + " already exists"
            );
        }

        MenuCategoryModel category =
                menuCategoryRepository.findById(request.menuCategoryId())
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Menu category not found"
                                )
                        );

        if (!category.getRestaurant().getId()
                .equals(restaurant.getId())) {

            throw new ResourceNotFoundException(
                    "Menu category does not belong to your restaurant"
            );
        }

        MenuItemModel menuItem = new MenuItemModel();

        menuItem.setName(request.name());
        menuItem.setDescription(request.description());
        menuItem.setPrice(request.price());
        menuItem.setMenuCategory(category);
        menuItem.setAvailable(true);

        MenuItemModel savedItem =
                menuItemRepository.save(menuItem);

        return menuItemMapper.toResponse(savedItem);
    }


    @Override
    public MenuCategoryResponse getMenuCategoryById(Long id) {

        MenuCategoryModel category =
                menuCategoryRepository.findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Menu category with id "
                                                + id
                                                + " not found"
                                )
                        );

        return menuMapper.toResponse(category);
    }


    @Override
    public List<MenuCategoryResponse> getAllMenuCategories() {

        return menuCategoryRepository.findAll()
                .stream()
                .map(menuMapper::toResponse)
                .toList();
    }


    @Override
    public List<MenuCategoryResponse> getMenuCategoriesByRestaurantId(
            Long restaurantId
    ) {

        return menuCategoryRepository
                .findByRestaurantId(restaurantId)
                .stream()
                .map(menuMapper::toResponse)
                .toList();
    }


    @Override
    public MenuItemResponse getMenuItemById(Long id) {

        MenuItemModel menuItem =
                menuItemRepository.findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Menu item with id "
                                                + id
                                                + " not found"
                                )
                        );

        return menuItemMapper.toResponse(menuItem);
    }


    @Override
    public List<MenuItemResponse> getMenuItemsByCategoryId(
            Long id
    ) {

        return menuItemRepository
                .findAllByMenuCategoryId(id)
                .stream()
                .map(menuItemMapper::toResponse)
                .toList();
    }


    @Override
    @Transactional
    public MenuCategoryResponse updateMenuCategory(
            Long id,
            UpdateMenuCategoryRequest request
    ) {

        RestaurantModel restaurant = getCurrentRestaurant();

        MenuCategoryModel category =
                menuCategoryRepository.findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Menu category with id "
                                                + id
                                                + " not found"
                                )
                        );

        verifyCategoryOwnership(category, restaurant);

        category.setName(request.name());
        category.setDescription(request.description());

        MenuCategoryModel savedCategory =
                menuCategoryRepository.save(category);

        return menuMapper.toResponse(savedCategory);
    }


    @Override
    @Transactional
    public MenuItemResponse updateMenuItem(
            Long id,
            UpdateMenuItemRequest request
    ) {

        RestaurantModel restaurant = getCurrentRestaurant();

        MenuItemModel menuItem =
                menuItemRepository.findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Menu item with id "
                                                + id
                                                + " not found"
                                )
                        );

        if (!menuItem.getMenuCategory()
                .getRestaurant()
                .getId()
                .equals(restaurant.getId())) {

            throw new ResourceNotFoundException(
                    "Menu item does not belong to your restaurant"
            );
        }

        menuItem.setName(request.name());
        menuItem.setDescription(request.description());
        menuItem.setPrice(request.price());

        MenuItemModel savedItem =
                menuItemRepository.save(menuItem);

        return menuItemMapper.toResponse(savedItem);
    }


    @Override
    @Transactional
    public void deleteMenuCategory(Long id) {

        RestaurantModel restaurant = getCurrentRestaurant();

        MenuCategoryModel category =
                menuCategoryRepository.findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Menu category not found"
                                )
                        );

        verifyCategoryOwnership(category, restaurant);

        menuCategoryRepository.delete(category);
    }


    @Override
    @Transactional
    public void deleteMenuItem(Long id) {

        RestaurantModel restaurant = getCurrentRestaurant();

        MenuItemModel menuItem =
                menuItemRepository.findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Menu item not found"
                                )
                        );

        if (!menuItem.getMenuCategory()
                .getRestaurant()
                .getId()
                .equals(restaurant.getId())) {

            throw new ResourceNotFoundException(
                    "Menu item does not belong to your restaurant"
            );
        }

        menuItemRepository.delete(menuItem);
    }


    private RestaurantModel getCurrentRestaurant() {

        Long userId = currentUserService.getCurrentUserId();

        UserModel user =
                userRepository.findById(userId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "User not found"
                                )
                        );

        return restaurantRepository.findByUser(user)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Restaurant not found for current user"
                        )
                );
    }


    private void verifyCategoryOwnership(
            MenuCategoryModel category,
            RestaurantModel restaurant
    ) {

        if (!category.getRestaurant()
                .getId()
                .equals(restaurant.getId())) {

            throw new ResourceNotFoundException(
                    "Menu category does not belong to your restaurant"
            );
        }
    }
}