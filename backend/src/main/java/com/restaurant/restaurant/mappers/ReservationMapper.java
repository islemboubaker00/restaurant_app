package com.restaurant.restaurant.mappers;

import com.restaurant.restaurant.dtos.response.reservation.ReservationResponse;
import com.restaurant.restaurant.models.reservationModels.ReservationModel;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface ReservationMapper {
    @Mapping(target = "restaurantId", source ="restaurant.id")
    @Mapping(target = "restaurantName", source = "restaurant.restaurantName")
    @Mapping(target = "userId", source = "user.id")
    @Mapping(target = "userName", source = "user.userName")
    ReservationResponse toResponse(ReservationModel reservation);
}
