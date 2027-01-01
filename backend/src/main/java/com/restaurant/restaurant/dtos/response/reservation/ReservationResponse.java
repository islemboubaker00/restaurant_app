package com.restaurant.restaurant.dtos.response.reservation;

import java.time.LocalDateTime;

import com.restaurant.restaurant.enums.ReservationStatus;

public record ReservationResponse(
    Long id,
    String phoneNumber,
    LocalDateTime reservationDate,
    int peopleCount,
    ReservationStatus status,

    Long restaurantId,
    String restaurantName,

    Long userId,
    String userName

) {}