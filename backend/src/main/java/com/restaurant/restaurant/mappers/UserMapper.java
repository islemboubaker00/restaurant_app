package com.restaurant.restaurant.mappers;

import com.restaurant.restaurant.dtos.response.user.UserResponse;
import com.restaurant.restaurant.models.userModels.UserModel;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", uses = {RestaurantMapper.class, RestaurantRequestMapper.class})
public interface UserMapper {
    @Mapping(target = "username", source="userName")
    @Mapping(target = "userRole", source="role")

    UserResponse toResponse(UserModel user);
}
