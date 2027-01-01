package com.restaurant.restaurant.repositories;

import com.restaurant.restaurant.models.RestaurantRequestModel;
import com.restaurant.restaurant.models.userModels.UserModel;
import com.restaurant.restaurant.enums.RestaurantRequestStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface RestaurantRequestRepository
        extends JpaRepository<RestaurantRequestModel, Long> {

    Optional<RestaurantRequestModel> findByUser(UserModel user);

    List<RestaurantRequestModel> findByStatus(
            RestaurantRequestStatus status
    );
}