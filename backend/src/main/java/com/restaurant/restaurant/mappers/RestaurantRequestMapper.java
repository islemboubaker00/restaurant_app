package com.restaurant.restaurant.mappers;

import com.restaurant.restaurant.dtos.response.restaurant.RestaurantRequestResponse;
import com.restaurant.restaurant.models.RestaurantRequestModel;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface RestaurantRequestMapper {

    @Mapping(
            target = "userId",
            source = "user.id"
    )
    @Mapping(
            target = "name",
            source = "restaurantName"
    )
    RestaurantRequestResponse toResponse(
            RestaurantRequestModel restaurantRequest
    );
}