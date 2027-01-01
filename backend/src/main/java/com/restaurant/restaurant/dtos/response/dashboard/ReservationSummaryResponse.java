package com.restaurant.restaurant.dtos.response.dashboard;

import com.restaurant.restaurant.enums.ReservationStatus;

import java.time.LocalDateTime;

public record ReservationSummaryResponse(
        Long id,
        Long restaurantId,
        String restaurantName,
        LocalDateTime date,
        int peopleCount,
        ReservationStatus status
) {
}
