package com.restaurant.restaurant.repositories.orderRepositories;
import com.restaurant.restaurant.enums.OrderStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import com.restaurant.restaurant.models.orderModels.OrderModel;


import java.util.List;
import java.util.Optional;

public interface OrderRepository extends JpaRepository<OrderModel, Long> {
    Optional<OrderModel> findByUserIdAndRestaurantIdAndOrderStatus(
            Long userId,
            Long restaurantId,
            OrderStatus orderStatus
            );

    List<OrderModel> findByUserIdAndOrderStatusIn(
            Long userId,
            List<OrderStatus> orderStatuses
    );
    List<OrderModel> findByRestaurantUserIdAndOrderStatusIn(
            Long userId,
            List<OrderStatus> orderStatuses
    );
    List<OrderModel> findByRestaurantUserId(Long userId);

    List<OrderModel> findByUserId(Long userId);
}
