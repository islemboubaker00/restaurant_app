package com.restaurant.restaurant.services;

import com.restaurant.restaurant.dtos.request.reservation.CreateReservationRequest;
import com.restaurant.restaurant.dtos.request.reservation.UpdateReservationRequest;
import com.restaurant.restaurant.dtos.request.reservation.UpdateReservationStatusRequest;
import com.restaurant.restaurant.dtos.response.reservation.ReservationResponse;

import java.util.List;

public interface ReservationService {
    ReservationResponse createReservation (CreateReservationRequest createReservationRequest);
    ReservationResponse getReservation (Long reservationId);
    List<ReservationResponse> getAllReservations();
    ReservationResponse updateCostumerReservation (Long id,UpdateReservationRequest updateReservationRequest);
    ReservationResponse updateRestaurantReservation (Long id, UpdateReservationStatusRequest updateReservationStatusRequest);
    void deleteReservation (Long id);
}
