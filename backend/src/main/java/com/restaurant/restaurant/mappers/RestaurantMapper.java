package com.restaurant.restaurant.mappers;

import com.restaurant.restaurant.dtos.response.restaurant.RestaurantResponse;
import com.restaurant.restaurant.models.userModels.RestaurantModel;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface RestaurantMapper {

    @Mapping(source = "restaurantName", target = "name")
    RestaurantResponse toResponse(RestaurantModel restaurantModel);
}