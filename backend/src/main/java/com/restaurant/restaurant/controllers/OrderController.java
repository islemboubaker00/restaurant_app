package com.restaurant.restaurant.controllers;


import com.restaurant.restaurant.dtos.request.order.CreateOrderRequest;
import com.restaurant.restaurant.dtos.request.order.UpdateOrderRequest;
import com.restaurant.restaurant.dtos.request.order.UpdateOrderStatusRequest;
import com.restaurant.restaurant.dtos.response.order.OrderItemResponse;
import com.restaurant.restaurant.dtos.response.order.OrderResponse;
import com.restaurant.restaurant.services.OrderService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/order")
@RequiredArgsConstructor
public class OrderController {
    private final OrderService orderService;

    @PostMapping
    public ResponseEntity<OrderResponse> createOrder(
            @Valid @RequestBody CreateOrderRequest createOrderRequest){
        return ResponseEntity.ok(
                orderService.createOrder(createOrderRequest)
        );
    }

    @PutMapping("/{id}")
    public ResponseEntity<OrderResponse> updateOrder(
            @PathVariable Long id,
            @Valid @RequestBody UpdateOrderRequest updateOrderRequest){
        return ResponseEntity.ok(
                orderService.updateOrder(id, updateOrderRequest));
    }

    @GetMapping("/{id}")
    public ResponseEntity<OrderResponse> getOrderById(
            @PathVariable Long id
    ){
        return ResponseEntity.ok(
                orderService.getOrderById(id));
    }

    @GetMapping
    public ResponseEntity<List<OrderResponse>> getOrders(){
        return ResponseEntity.ok(
                orderService.getOrders()
        );
    }

    @PatchMapping("/{id}/status")
    public ResponseEntity<OrderResponse> updateOrderStatus(
            @PathVariable Long id,
            @Valid @RequestBody UpdateOrderStatusRequest request
    ) {
        return ResponseEntity.ok(
                orderService.updateRestaurantOrderStatus(id, request)
        );
    }

    @GetMapping("/{id}/items")
    public ResponseEntity<List<OrderItemResponse>> getOrderItemsByOrderId(
            @PathVariable Long id
    ){
        return ResponseEntity.ok(
                orderService.getOrderItemsByOrderId(id)
        );
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteOrder(
            @PathVariable Long id
    ){
        orderService.deleteOrder(id);
        return ResponseEntity.noContent().build();
    }

    @DeleteMapping("/item/{id}")
    public ResponseEntity<Void> deleteOrderItem(
            @PathVariable Long id
    ){
        orderService.deleteOrderItem(id);
        return ResponseEntity.noContent().build();
    }

}