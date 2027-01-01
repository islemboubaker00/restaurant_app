package com.restaurant.restaurant.dtos.request.reservation;
import com.restaurant.restaurant.enums.ReservationStatus;
import jakarta.validation.constraints.NotNull;

public record UpdateReservationStatusRequest(
    @NotNull(message = "Reservation status is required")
    ReservationStatus status
) {
    
}
