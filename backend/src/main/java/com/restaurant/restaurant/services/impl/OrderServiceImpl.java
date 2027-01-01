package com.restaurant.restaurant.services.impl;

import com.restaurant.restaurant.enums.Role;
import com.restaurant.restaurant.dtos.request.order.CreateOrderItemRequest;
import com.restaurant.restaurant.dtos.request.order.CreateOrderRequest;
import com.restaurant.restaurant.dtos.request.order.UpdateOrderRequest;
import com.restaurant.restaurant.dtos.request.order.UpdateOrderStatusRequest;
import com.restaurant.restaurant.dtos.response.order.OrderItemResponse;
import com.restaurant.restaurant.dtos.response.order.OrderResponse;
import com.restaurant.restaurant.exceptions.BadRequestException;
import com.restaurant.restaurant.exceptions.ResourceNotFoundException;
import com.restaurant.restaurant.exceptions.UserAlreadyExistsException;
import com.restaurant.restaurant.mappers.OrderItemMapper;
import com.restaurant.restaurant.mappers.OrderMapper;
import com.restaurant.restaurant.models.menuModels.MenuItemModel;
import com.restaurant.restaurant.models.orderModels.OrderItemModel;
import com.restaurant.restaurant.models.orderModels.OrderModel;
import com.restaurant.restaurant.models.userModels.RestaurantModel;
import com.restaurant.restaurant.models.userModels.UserModel;
import com.restaurant.restaurant.repositories.RestaurantRepository;
import com.restaurant.restaurant.repositories.UserRepository;
import com.restaurant.restaurant.repositories.menuRepositories.MenuItemRepository;
import com.restaurant.restaurant.repositories.orderRepositories.OrderItemRepository;
import com.restaurant.restaurant.repositories.orderRepositories.OrderRepository;
import com.restaurant.restaurant.security.CurrentUserService;
import com.restaurant.restaurant.enums.OrderStatus;
import com.restaurant.restaurant.services.OrderService;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Service
@RequiredArgsConstructor
public class OrderServiceImpl implements OrderService {

    private final UserRepository userRepository;
    private final RestaurantRepository restaurantRepository;
    private final MenuItemRepository menuItemRepository;
    private final OrderRepository orderRepository;
    private final OrderItemRepository orderItemRepository;
    private final OrderMapper orderMapper;
    private final OrderItemMapper orderItemMapper;
    private final CurrentUserService currentUserService;


    @Override
    @Transactional
    public OrderResponse createOrder(CreateOrderRequest request) {

        Long userId = currentUserService.getCurrentUserId();

        UserModel user = userRepository.findById(userId)
                .orElseThrow(() ->
                        new ResourceNotFoundException("User not found"));

        RestaurantModel restaurant = restaurantRepository.findById(
                request.restaurantId()
        ).orElseThrow(() ->
                new ResourceNotFoundException("Restaurant not found"));

        if (orderRepository
                .findByUserIdAndRestaurantIdAndOrderStatus(
                        userId,
                        restaurant.getId(),
                        OrderStatus.PENDING
                )
                .isPresent()) {

            throw new UserAlreadyExistsException(
                    "You already have a pending order for this restaurant."
            );
        }

        OrderModel order = new OrderModel();

        order.setUser(user);
        order.setRestaurant(restaurant);
        order.setDescription(request.description());
        order.setOrderStatus(OrderStatus.PENDING);
        order.setCreatedAt(LocalDateTime.now());
        order.setUpdatedAt(LocalDateTime.now());

        OrderModel savedOrder = orderRepository.save(order);

        List<OrderItemModel> orderItems = new ArrayList<>();

        for (CreateOrderItemRequest itemRequest : request.orderItems()) {

            MenuItemModel menuItem = menuItemRepository
                    .findById(itemRequest.menuItemId())
                    .orElseThrow(() ->
                            new ResourceNotFoundException(
                                    "Menu item not found"
                            ));

            verifyMenuItemBelongsToRestaurant(
                    menuItem,
                    restaurant
            );

            OrderItemModel orderItem = new OrderItemModel();

            orderItem.setOrder(savedOrder);
            orderItem.setMenuItem(menuItem);
            orderItem.setQuantity(itemRequest.quantity());
            orderItem.setPrice(menuItem.getPrice());

            orderItems.add(orderItem);
        }

        orderItemRepository.saveAll(orderItems);

        BigDecimal totalPrice = orderItems.stream()
                .map(item ->
                        item.getPrice().multiply(
                                BigDecimal.valueOf(item.getQuantity())
                        )
                )
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        savedOrder.setOrderItems(orderItems);
        savedOrder.setTotalPrice(totalPrice);

        return orderMapper.toResponse(
                orderRepository.save(savedOrder)
        );
    }

    @Transactional
    @Override
    public OrderResponse updateRestaurantOrderStatus(
            Long id,
            UpdateOrderStatusRequest request
    ) {

        Long userId = currentUserService.getCurrentUserId();

        UserModel user = userRepository.findById(userId)
                .orElseThrow(() ->
                        new ResourceNotFoundException("User not found"));

        RestaurantModel restaurant = restaurantRepository.findByUser(user)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Restaurant not found for current user"
                        ));

        OrderModel order = orderRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException("Order not found"));

        if (!order.getRestaurant().getId()
                .equals(restaurant.getId())) {

            throw new ResourceNotFoundException("Order not found");
        }

        validateStatusTransition(
                order.getOrderStatus(),
                request.status()
        );

        order.setOrderStatus(request.status());
        order.setUpdatedAt(LocalDateTime.now());

        return orderMapper.toResponse(
                orderRepository.save(order)
        );
    }

    @Override
    @Transactional
    public OrderResponse updateOrder(
            Long id,
            UpdateOrderRequest request
    ) {

        Long userId = currentUserService.getCurrentUserId();

        OrderModel order = orderRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException("Order not found"));

        verifyOrderBelongsToUser(order, userId);

        if (order.getOrderStatus() != OrderStatus.PENDING) {
            throw new BadRequestException(
                    "Only pending orders can be updated"
            );
        }

        orderItemRepository.deleteAll(order.getOrderItems());

        List<OrderItemModel> newItems = new ArrayList<>();

        for (CreateOrderItemRequest itemRequest :
                request.orderItems()) {

            MenuItemModel menuItem = menuItemRepository
                    .findById(itemRequest.menuItemId())
                    .orElseThrow(() ->
                            new ResourceNotFoundException(
                                    "Menu item not found"
                            ));

            verifyMenuItemBelongsToRestaurant(
                    menuItem,
                    order.getRestaurant()
            );

            OrderItemModel orderItem = new OrderItemModel();

            orderItem.setOrder(order);
            orderItem.setMenuItem(menuItem);
            orderItem.setQuantity(itemRequest.quantity());
            orderItem.setPrice(menuItem.getPrice());

            newItems.add(orderItem);
        }

        orderItemRepository.saveAll(newItems);

        BigDecimal totalPrice = newItems.stream()
                .map(item ->
                        item.getPrice().multiply(
                                BigDecimal.valueOf(item.getQuantity())
                        )
                )
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        order.setOrderItems(newItems);
        order.setDescription(request.description());
        order.setTotalPrice(totalPrice);
        order.setUpdatedAt(LocalDateTime.now());

        return orderMapper.toResponse(
                orderRepository.save(order)
        );
    }


    @Override
    public OrderResponse getOrderById(Long id) {

        Long userId = currentUserService.getCurrentUserId();

        OrderModel order = orderRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException("Order not found"));
        verifyUserCanSeeOrder(order, userId);

        return orderMapper.toResponse(order);
    }


    @Override
    public List<OrderResponse> getOrders() {

        Long userId = currentUserService.getCurrentUserId();

        // An owner sees the orders of his restaurant
        List<OrderModel> orders =
                currentUserService.getCurrentUserRole() == Role.RESTAURANT
                        ? orderRepository.findByRestaurantUserId(userId)
                        : orderRepository.findByUserId(userId);

        return orders
                .stream()
                .map(orderMapper::toResponse)
                .toList();
    }


    @Override
    public List<OrderItemResponse> getOrderItemsByOrderId(
            Long id
    ) {

        Long userId = currentUserService.getCurrentUserId();

        OrderModel order = orderRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException("Order not found"));

        verifyUserCanSeeOrder(order, userId);

        return orderItemRepository.findByOrderId(id)
                .stream()
                .map(orderItemMapper::toResponse)
                .toList();
    }


    @Override
    @Transactional
    public void deleteOrder(Long id) {

        Long userId = currentUserService.getCurrentUserId();

        OrderModel order = orderRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException("Order not found"));

        verifyOrderBelongsToUser(order, userId);

        if (order.getOrderStatus() != OrderStatus.PENDING) {
            throw new BadRequestException(
                    "Only pending orders can be deleted"
            );
        }

        // The items point to the order, so they must be deleted first
        orderItemRepository.deleteAll(order.getOrderItems());
        orderRepository.delete(order);
    }


    @Override
    @Transactional
    public void deleteOrderItem(Long id) {

        Long userId = currentUserService.getCurrentUserId();

        OrderItemModel orderItem = orderItemRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Order item not found"
                        ));

        OrderModel order = orderItem.getOrder();

        verifyOrderBelongsToUser(order, userId);

        if (order.getOrderStatus() != OrderStatus.PENDING) {
            throw new BadRequestException(
                    "Only items from a pending order can be deleted"
            );
        }

        orderItemRepository.delete(orderItem);
    }


    private void verifyOrderBelongsToUser(
            OrderModel order,
            Long userId
    ) {

        if (!order.getUser().getId().equals(userId)) {
            throw new ResourceNotFoundException(
                    "Order not found"
            );
        }
    }


    private void verifyUserCanSeeOrder(
            OrderModel order,
            Long userId
    ) {

        boolean isCustomer =
                order.getUser().getId().equals(userId);
        boolean isOwner =
                order.getRestaurant().getUser().getId().equals(userId);

        if (!isCustomer && !isOwner) {
            throw new ResourceNotFoundException(
                    "Order not found"
            );
        }
    }


    private void verifyMenuItemBelongsToRestaurant(
            MenuItemModel menuItem,
            RestaurantModel restaurant
    ) {

        if (!menuItem.getMenuCategory()
                .getRestaurant()
                .getId()
                .equals(restaurant.getId())) {

            throw new ResourceNotFoundException(
                    "Menu item does not belong to this restaurant"
            );
        }
    }

    private void validateStatusTransition(
            OrderStatus currentStatus,
            OrderStatus newStatus
    ) {

        boolean valid = switch (currentStatus) {

            case PENDING ->
                    newStatus == OrderStatus.ACCEPTED
                            || newStatus == OrderStatus.CANCELLED;

            case ACCEPTED ->
                    newStatus == OrderStatus.PREPARED
                            || newStatus == OrderStatus.CANCELLED;

            case PREPARED ->
                    newStatus == OrderStatus.DELIVERED;

            case DELIVERED, CANCELLED ->
                    false;
        };

        if (!valid) {
            throw new BadRequestException(
                    "Invalid order status transition from "
                            + currentStatus
                            + " to "
                            + newStatus
            );
        }
    }
}