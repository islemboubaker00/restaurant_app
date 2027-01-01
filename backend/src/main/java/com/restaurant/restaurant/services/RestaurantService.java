package com.restaurant.restaurant.services;
import com.restaurant.restaurant.dtos.request.restaurant.CreateRestaurantRequest;
import com.restaurant.restaurant.dtos.request.restaurant.UpdateRestaurantRequest;
import com.restaurant.restaurant.dtos.response.restaurant.RestaurantResponse;

import java.util.List;

public interface RestaurantService {
    RestaurantResponse createRestaurant(CreateRestaurantRequest request);
    RestaurantResponse getRestaurantById(Long id);
    RestaurantResponse updateRestaurant(Long id, UpdateRestaurantRequest request);
    List<RestaurantResponse> getAllRestaurants();
    void deleteRestaurant(Long id);
}
