package com.restaurant.restaurant.mappers;


import org.mapstruct.Mapping;
import com.restaurant.restaurant.dtos.response.menu.MenuItemResponse;
import com.restaurant.restaurant.models.menuModels.MenuItemModel;
import org.mapstruct.Mapper;
import org.springframework.stereotype.Component;

@Component
@Mapper(componentModel = "spring", uses = MenuItemMapper.class)
public interface MenuItemMapper {
    @Mapping(target = "isAvailable", source = "available")
    MenuItemResponse toResponse(MenuItemModel menuItemModel);
}
