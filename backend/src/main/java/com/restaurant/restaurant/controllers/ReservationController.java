package com.restaurant.restaurant.controllers;

import com.restaurant.restaurant.dtos.request.reservation.CreateReservationRequest;
import com.restaurant.restaurant.dtos.request.reservation.UpdateReservationRequest;
import com.restaurant.restaurant.dtos.request.reservation.UpdateReservationStatusRequest;
import com.restaurant.restaurant.dtos.response.reservation.ReservationResponse;
import com.restaurant.restaurant.services.ReservationService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
@RestController
@RequestMapping("/reservation")
@RequiredArgsConstructor
public class ReservationController {

    private final ReservationService reservationService;

    @PostMapping
    public ResponseEntity<ReservationResponse> createReservation(
            @Valid @RequestBody CreateReservationRequest createReservationRequest
    ) {
        return ResponseEntity.ok(
                reservationService.createReservation(createReservationRequest)
        );
    }

    @GetMapping("/{id}")
    public ResponseEntity<ReservationResponse> getReservationById(
            @PathVariable Long id
    ) {
        return ResponseEntity.ok(
                reservationService.getReservation(id)
        );
    }

    @GetMapping
    public ResponseEntity<List<ReservationResponse>> getAllReservations() {
        return ResponseEntity.ok(
                reservationService.getAllReservations()
        );
    }

    @PatchMapping("/{id}/status")
    public ResponseEntity<ReservationResponse> updateRestaurantReservation(
            @PathVariable Long id,
            @Valid @RequestBody UpdateReservationStatusRequest updateReservationStatusRequest
    ) {
        return ResponseEntity.ok(
                reservationService.updateRestaurantReservation(
                        id,
                        updateReservationStatusRequest
                )
        );
    }

    @PutMapping("/{id}")
    public ResponseEntity<ReservationResponse> updateReservation(
            @PathVariable Long id,
            @Valid @RequestBody UpdateReservationRequest updateReservationRequest
    ) {
        return ResponseEntity.ok(
                reservationService.updateCostumerReservation(
                        id,
                        updateReservationRequest
                )
        );
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteReservationById(
            @PathVariable Long id
    ) {
        reservationService.deleteReservation(id);
        return ResponseEntity.noContent().build();
    }
}