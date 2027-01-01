package com.restaurant.restaurant.services;

import com.restaurant.restaurant.dtos.request.restaurant.CreateRestaurantRequest;
import com.restaurant.restaurant.dtos.request.restaurant.UpdateRestaurantRequestStatusRequest;
import com.restaurant.restaurant.dtos.response.restaurant.RestaurantRequestResponse;
import com.restaurant.restaurant.enums.RestaurantRequestStatus;

import java.util.List;

public interface RestaurantRequestService {

    RestaurantRequestResponse createRequest(
            CreateRestaurantRequest request
    );

    List<RestaurantRequestResponse> getAllRequests(
            RestaurantRequestStatus status
    );

    RestaurantRequestResponse updateRequestStatus(
            Long id,
            UpdateRestaurantRequestStatusRequest request
    );
}