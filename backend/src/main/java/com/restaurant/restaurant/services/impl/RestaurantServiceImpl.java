package com.restaurant.restaurant.services.impl;
import com.restaurant.restaurant.enums.Role;
import com.restaurant.restaurant.models.userModels.UserModel;
import com.restaurant.restaurant.repositories.UserRepository;
import com.restaurant.restaurant.security.CurrentUserService;
import org.springframework.security.access.AccessDeniedException;
import com.restaurant.restaurant.mappers.RestaurantMapper;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;

import com.restaurant.restaurant.dtos.request.restaurant.CreateRestaurantRequest;
import com.restaurant.restaurant.dtos.request.restaurant.UpdateRestaurantRequest;
import com.restaurant.restaurant.dtos.response.restaurant.RestaurantResponse;
import com.restaurant.restaurant.exceptions.ResourceNotFoundException;
import com.restaurant.restaurant.exceptions.UserAlreadyExistsException;
import com.restaurant.restaurant.models.userModels.RestaurantModel;
import com.restaurant.restaurant.repositories.RestaurantRepository;
import com.restaurant.restaurant.services.RestaurantService;

import lombok.RequiredArgsConstructor;

import java.util.List;

@Service
@RequiredArgsConstructor
public class RestaurantServiceImpl implements RestaurantService {

    private final RestaurantRepository restaurantRepository;
    private final RestaurantMapper restaurantMapper;
    private final UserRepository userRepository;
    private final CurrentUserService currentUserService;

    @Override
    @Transactional
    public RestaurantResponse createRestaurant(
            CreateRestaurantRequest request
    ) {
        if (restaurantRepository.existsByEmail(request.email())) {
            throw new UserAlreadyExistsException(
                    "Restaurant with email "
                            + request.email()
                            + " already exists"
            );
        }

        Long userId = currentUserService.getCurrentUserId();

        UserModel user = userRepository.findById(userId)
                .orElseThrow(() ->
                        new ResourceNotFoundException("User not found"));

        // One user can own only one restaurant
        if (restaurantRepository.findByUser(user).isPresent()) {
            throw new UserAlreadyExistsException(
                    "You already have a restaurant"
            );
        }

        RestaurantModel restaurant = new RestaurantModel();

        restaurant.setUser(user);
        restaurant.setRestaurantName(request.name());
        restaurant.setAddress(request.address());
        restaurant.setRestaurantType(request.restaurantType());
        restaurant.setPhoneNumber(request.phoneNumber());
        restaurant.setEmail(request.email());
        restaurant.setImageUrl(request.imageUrl());

        RestaurantModel savedRestaurant =
                restaurantRepository.save(restaurant);

        return restaurantMapper.toResponse(savedRestaurant);
    }

    @Override
    public RestaurantResponse getRestaurantById(Long id) {
        RestaurantModel restaurant =
                restaurantRepository.findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Restaurant not found"
                                )
                        );

        return restaurantMapper.toResponse(restaurant);
    }

    @Override
    @Transactional
    public RestaurantResponse updateRestaurant(
            Long id,
            UpdateRestaurantRequest request
    ) {
        RestaurantModel restaurant =
                restaurantRepository.findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Restaurant not found"
                                )
                        );

        verifyRestaurantOwnership(restaurant);

        restaurant.setRestaurantName(request.name());
        restaurant.setAddress(request.address());
        restaurant.setRestaurantType(request.restaurantType());
        restaurant.setPhoneNumber(request.phoneNumber());
        restaurant.setEmail(request.email());
        restaurant.setImageUrl(request.imageUrl());

        RestaurantModel updatedRestaurant =
                restaurantRepository.save(restaurant);

        return restaurantMapper.toResponse(updatedRestaurant);
    }

    @Override
    public List<RestaurantResponse> getAllRestaurants() {

        System.out.println("RESTAURANT IDS: "
                + restaurantRepository.findAllIds());

        return restaurantRepository.findAll()
                .stream()
                .map(restaurantMapper::toResponse)
                .toList();
    }

    @Override
    public void deleteRestaurant(Long id) {
        RestaurantModel restaurant =
                restaurantRepository.findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Restaurant not found"
                                )
                        );

        verifyRestaurantOwnership(restaurant);

        restaurantRepository.delete(restaurant);
    }


    private void verifyRestaurantOwnership(
            RestaurantModel restaurant
    ) {

        // An admin can manage every restaurant
        if (currentUserService.getCurrentUserRole() == Role.ADMIN) {
            return;
        }

        Long userId = currentUserService.getCurrentUserId();

        if (!restaurant.getUser().getId().equals(userId)) {
            throw new AccessDeniedException(
                    "You are not allowed to modify this restaurant"
            );
        }
    }
}