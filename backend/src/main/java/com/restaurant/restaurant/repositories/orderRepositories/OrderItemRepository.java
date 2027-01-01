package com.restaurant.restaurant.repositories.orderRepositories;
import org.springframework.data.jpa.repository.JpaRepository;

import com.restaurant.restaurant.models.orderModels.OrderItemModel;

import java.util.List;


public interface OrderItemRepository extends JpaRepository<OrderItemModel, Long> {
    List<OrderItemModel> findByOrderId(Long orderId);
}
