package com.restaurant.restaurant.mappers;

import com.restaurant.restaurant.dtos.response.order.OrderItemResponse;
import com.restaurant.restaurant.models.orderModels.OrderItemModel;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel="spring")
public interface OrderItemMapper {
    @Mapping(target = "id" , source = "id")
    @Mapping(target = "itemId",source = "menuItem.id")
    @Mapping(target = "name",source = "menuItem.name")
    OrderItemResponse toResponse(OrderItemModel item);
}