package com.restaurant.restaurant.services;

import com.restaurant.restaurant.dtos.request.order.CreateOrderRequest;
import com.restaurant.restaurant.dtos.request.order.UpdateOrderRequest;
import com.restaurant.restaurant.dtos.request.order.UpdateOrderStatusRequest;
import com.restaurant.restaurant.dtos.response.order.OrderItemResponse;
import com.restaurant.restaurant.dtos.response.order.OrderResponse;

import java.util.List;

public interface OrderService {
    OrderResponse createOrder(CreateOrderRequest createOrderRequest);

    OrderResponse updateRestaurantOrderStatus(
            Long id,
            UpdateOrderStatusRequest request
    );
    OrderResponse updateOrder(Long id, UpdateOrderRequest updateOrderRequest);
    OrderResponse getOrderById(Long id);
    List<OrderResponse> getOrders();
    List<OrderItemResponse> getOrderItemsByOrderId(Long id);
    void deleteOrder(Long id);
    void deleteOrderItem(Long id);
}
