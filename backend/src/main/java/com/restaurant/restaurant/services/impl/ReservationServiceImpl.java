package com.restaurant.restaurant.services.impl;

import com.restaurant.restaurant.enums.Role;
import com.restaurant.restaurant.dtos.request.reservation.CreateReservationRequest;
import com.restaurant.restaurant.dtos.request.reservation.UpdateReservationRequest;
import com.restaurant.restaurant.dtos.request.reservation.UpdateReservationStatusRequest;
import com.restaurant.restaurant.dtos.response.reservation.ReservationResponse;
import com.restaurant.restaurant.enums.ReservationStatus;
import com.restaurant.restaurant.exceptions.BadRequestException;
import com.restaurant.restaurant.exceptions.ResourceNotFoundException;
import com.restaurant.restaurant.mappers.ReservationMapper;
import com.restaurant.restaurant.models.userModels.RestaurantModel;
import com.restaurant.restaurant.models.reservationModels.ReservationModel;
import com.restaurant.restaurant.repositories.RestaurantRepository;
import com.restaurant.restaurant.repositories.UserRepository;
import com.restaurant.restaurant.repositories.reservationRepositories.ReservationRepository;
import com.restaurant.restaurant.security.CurrentUserService;
import com.restaurant.restaurant.services.ReservationService;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;
import java.util.List;


@Service
@RequiredArgsConstructor
public class ReservationServiceImpl implements ReservationService {
    private final ReservationRepository reservationRepository;
    private final UserRepository userRepository;
    private final ReservationMapper reservationMapper;
    private final RestaurantRepository restaurantRepository;
    private final CurrentUserService currentUserService;

    @Override
    @Transactional
    public ReservationResponse createReservation(CreateReservationRequest createReservationRequest) {
        ReservationModel reservationModel = new ReservationModel();
        reservationModel.setReservationDate(createReservationRequest.reservationDate());
        reservationModel.setCreatedAt(LocalDateTime.now());
        reservationModel.setPeopleCount(createReservationRequest.peopleCount());
        reservationModel.setPhoneNumber(createReservationRequest.phoneNumber());
        RestaurantModel restaurantModel = restaurantRepository.findById(createReservationRequest.restaurantId())
                .orElseThrow(()-> new ResourceNotFoundException("Restaurant not found"));
        reservationModel.setRestaurant(restaurantModel);
        reservationModel.setStatus(ReservationStatus.PENDING);
        reservationModel.setUpdatedAt(LocalDateTime.now());
        Long userId = currentUserService.getCurrentUserId();
        reservationModel.setUser(userRepository.findById(userId)
                .orElseThrow(()-> new ResourceNotFoundException("User not found")));
        ReservationModel savedReservationModel = reservationRepository.save(reservationModel);
        return reservationMapper.toResponse(savedReservationModel);
    }

    @Override
    public ReservationResponse getReservation(Long reservationId) {
        ReservationModel reservationModel= reservationRepository.findById(reservationId)
                .orElseThrow(()-> new ResourceNotFoundException("Reservation not found"));
        verifyUserCanSeeReservation(reservationModel);
        return reservationMapper.toResponse(reservationModel);
    }

    @Override
    public List<ReservationResponse> getAllReservations() {
        Long userId = currentUserService.getCurrentUserId();

        // Each role sees only its own reservations
        List<ReservationModel> reservations =
                switch (currentUserService.getCurrentUserRole()) {
                    case CUSTOMER -> reservationRepository.findByUserId(userId);
                    case RESTAURANT -> reservationRepository.findByRestaurantUserId(userId);
                    case ADMIN -> reservationRepository.findAll();
                };

        return reservations
                .stream().map(reservationMapper::toResponse)
                .toList();
    }

    @Override
    @Transactional
    public ReservationResponse updateCostumerReservation(Long id, UpdateReservationRequest updateReservationRequest) {
        ReservationModel reservationModel = reservationRepository.findById(id)
                .orElseThrow(()-> new ResourceNotFoundException("Reservation not found"));
        verifyReservationBelongsToUser(reservationModel);
        if(reservationModel.getStatus().equals(ReservationStatus.PENDING)) {
            reservationModel.setPhoneNumber(updateReservationRequest.phoneNumber());
            reservationModel.setReservationDate(updateReservationRequest.reservationDate());
            reservationModel.setUpdatedAt(LocalDateTime.now());
            reservationModel.setPeopleCount(updateReservationRequest.peopleCount());
            ReservationModel savedReservationModel =reservationRepository.save(reservationModel);
            return reservationMapper.toResponse(savedReservationModel);
        }
        throw new BadRequestException("Reservation is not PENDING");
    }

    @Override
    public ReservationResponse updateRestaurantReservation(Long id, UpdateReservationStatusRequest request) {
        ReservationModel reservation = reservationRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException("Reservation not found")
                );
        Long currentUserId = currentUserService.getCurrentUserId();

        Long restaurantOwnerId = reservation.getRestaurant()
                .getUser()
                .getId();

        if (!currentUserId.equals(restaurantOwnerId)) {
            throw new AccessDeniedException(
                    "You are not allowed to modify this reservation"
            );
        }

        if (reservation.getStatus() != ReservationStatus.PENDING) {
            throw new BadRequestException(
                    "Only pending reservations can be updated"
            );
        }

        ReservationStatus newStatus = request.status();

        if (newStatus != ReservationStatus.ACCEPTED
                && newStatus != ReservationStatus.REJECTED) {

            throw new BadRequestException(
                    "Restaurant can only accept or reject a reservation"
            );
        }

        reservation.setStatus(newStatus);
        reservation.setUpdatedAt(LocalDateTime.now());

        ReservationModel savedReservation =
                reservationRepository.save(reservation);

        // 9. Return response
        return reservationMapper.toResponse(savedReservation);
    }


    @Override
    @Transactional
    public void deleteReservation(Long id) {
        ReservationModel reservation = reservationRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Reservation not found"));
        if (currentUserService.getCurrentUserRole() != Role.ADMIN) {
            verifyReservationBelongsToUser(reservation);
        }
        reservationRepository.delete(reservation);
    }


    private void verifyReservationBelongsToUser(
            ReservationModel reservation
    ) {
        Long userId = currentUserService.getCurrentUserId();

        if (!reservation.getUser().getId().equals(userId)) {
            throw new ResourceNotFoundException("Reservation not found");
        }
    }


    private void verifyUserCanSeeReservation(
            ReservationModel reservation
    ) {
        Long userId = currentUserService.getCurrentUserId();

        boolean isAdmin =
                currentUserService.getCurrentUserRole() == Role.ADMIN;
        boolean isCustomer =
                reservation.getUser().getId().equals(userId);
        boolean isOwner =
                reservation.getRestaurant().getUser().getId().equals(userId);

        if (!isAdmin && !isCustomer && !isOwner) {
            throw new ResourceNotFoundException("Reservation not found");
        }
    }
}
