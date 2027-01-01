package com.restaurant.restaurant.mappers;
import com.restaurant.restaurant.dtos.response.order.OrderResponse;
import com.restaurant.restaurant.models.orderModels.OrderModel;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;


@Mapper(componentModel = "spring",uses = OrderItemMapper.class)
public interface OrderMapper {
    @Mapping(target = "orderId", source = "id")
    @Mapping(target = "restaurantId", source= "restaurant.id")
    @Mapping(target = "restaurantName", source= "restaurant.restaurantName")
    OrderResponse toResponse(OrderModel order);
}