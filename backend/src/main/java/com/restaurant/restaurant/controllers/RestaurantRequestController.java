package com.restaurant.restaurant.controllers;

import com.restaurant.restaurant.dtos.request.restaurant.CreateRestaurantRequest;
import com.restaurant.restaurant.dtos.request.restaurant.UpdateRestaurantRequestStatusRequest;
import com.restaurant.restaurant.dtos.response.restaurant.RestaurantRequestResponse;
import com.restaurant.restaurant.enums.RestaurantRequestStatus;
import com.restaurant.restaurant.services.RestaurantRequestService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/restaurant-requests")
@RequiredArgsConstructor
public class RestaurantRequestController {

    private final RestaurantRequestService restaurantRequestService;

    @PostMapping
    public ResponseEntity<RestaurantRequestResponse> createRequest(
            @Valid @RequestBody CreateRestaurantRequest request
    ) {
        return ResponseEntity.ok(
                restaurantRequestService.createRequest(request)
        );
    }

    @GetMapping
    public ResponseEntity<List<RestaurantRequestResponse>> getAllRequests(
            @RequestParam(required = false) RestaurantRequestStatus status
    ) {
        return ResponseEntity.ok(
                restaurantRequestService.getAllRequests(status)
        );
    }

    @PatchMapping("/{id}/status")
    public ResponseEntity<RestaurantRequestResponse> updateRequestStatus(
            @PathVariable Long id,
            @Valid @RequestBody UpdateRestaurantRequestStatusRequest request
    ) {
        return ResponseEntity.ok(
                restaurantRequestService.updateRequestStatus(id, request)
        );
    }
}