package com.restaurant.restaurant.repositories;
import com.restaurant.restaurant.models.userModels.UserModel;
import org.springframework.data.jpa.repository.JpaRepository;

import com.restaurant.restaurant.models.userModels.RestaurantModel;
import org.springframework.data.jpa.repository.Query;

import java.util.List;
import java.util.Optional;

public interface RestaurantRepository extends JpaRepository<RestaurantModel, Long> {
    @Query(value = "SELECT id FROM restaurants", nativeQuery = true)
    List<Long> findAllIds();
    boolean existsByEmail(String email);
    Optional<RestaurantModel> findByUser(UserModel userModel);


}
