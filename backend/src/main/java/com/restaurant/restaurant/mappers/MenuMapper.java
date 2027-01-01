package com.restaurant.restaurant.mappers;

import com.restaurant.restaurant.dtos.response.menu.MenuCategoryResponse;
import com.restaurant.restaurant.models.menuModels.MenuCategoryModel;
import org.mapstruct.Mapper;
import org.springframework.stereotype.Component;

@Component
@Mapper(componentModel = "spring" , uses = MenuItemMapper.class)
public interface MenuMapper {
    MenuCategoryResponse toResponse(MenuCategoryModel menuCategoryModel);
}
