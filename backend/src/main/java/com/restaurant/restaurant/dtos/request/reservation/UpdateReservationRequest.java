package com.restaurant.restaurant.dtos.request.reservation;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import java.time.LocalDateTime;
import jakarta.validation.constraints.NotNull;
import org.springframework.format.annotation.DateTimeFormat;
import jakarta.validation.constraints.Size;

public record UpdateReservationRequest(
    @NotBlank(message = "Phone number is required")
    @Size(min = 8, max = 15, message = "Phone number must be between 8 and 15 characters")
    String phoneNumber,
    @Min(value = 1, message = "People count must be at least 1")
    int peopleCount,
    @NotNull(message = "Reservation date is required")
    @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME)
    LocalDateTime reservationDate
) {}