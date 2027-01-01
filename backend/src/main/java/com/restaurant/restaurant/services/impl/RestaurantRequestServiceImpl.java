package com.restaurant.restaurant.services.impl;

import com.restaurant.restaurant.dtos.request.restaurant.CreateRestaurantRequest;
import com.restaurant.restaurant.dtos.request.restaurant.UpdateRestaurantRequestStatusRequest;
import com.restaurant.restaurant.dtos.response.restaurant.RestaurantRequestResponse;
import com.restaurant.restaurant.enums.RestaurantRequestStatus;
import com.restaurant.restaurant.enums.Role;
import com.restaurant.restaurant.exceptions.BadRequestException;
import com.restaurant.restaurant.exceptions.ResourceNotFoundException;
import com.restaurant.restaurant.mappers.RestaurantRequestMapper;
import com.restaurant.restaurant.models.RestaurantRequestModel;
import com.restaurant.restaurant.models.userModels.RestaurantModel;
import com.restaurant.restaurant.models.userModels.UserModel;
import com.restaurant.restaurant.repositories.RestaurantRepository;
import com.restaurant.restaurant.repositories.RestaurantRequestRepository;
import com.restaurant.restaurant.repositories.UserRepository;
import com.restaurant.restaurant.security.CurrentUserService;
import com.restaurant.restaurant.services.RestaurantRequestService;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class RestaurantRequestServiceImpl
        implements RestaurantRequestService {

    private final RestaurantRequestRepository restaurantRequestRepository;
    private final UserRepository userRepository;
    private final RestaurantRepository restaurantRepository;
    private final RestaurantRequestMapper restaurantRequestMapper;
    private final CurrentUserService currentUserService;

    @Override
    @Transactional
    public RestaurantRequestResponse createRequest(
            CreateRestaurantRequest request
    ) {

        Long userId = currentUserService.getCurrentUserId();

        UserModel user = userRepository.findById(userId)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "User not found"
                        )
                );

        if (user.getRole() != Role.CUSTOMER) {
            throw new BadRequestException(
                    "Only customers can request a restaurant account"
            );
        }

        // A user has only one request. If it was rejected, we use it again
        RestaurantRequestModel restaurantRequest =
                restaurantRequestRepository.findByUser(user)
                        .orElse(new RestaurantRequestModel());

        if (restaurantRequest.getId() != null
                && restaurantRequest.getStatus() != RestaurantRequestStatus.REJECTED) {
            throw new BadRequestException(
                    "Restaurant request already exists"
            );
        }

        restaurantRequest.setUser(user);
        restaurantRequest.setRestaurantName(request.name());
        restaurantRequest.setDescription(request.description());
        restaurantRequest.setRestaurantType(request.restaurantType());
        restaurantRequest.setAddress(request.address());
        restaurantRequest.setPhoneNumber(request.phoneNumber());
        restaurantRequest.setEmail(request.email());

        restaurantRequest.setStatus(
                RestaurantRequestStatus.PENDING
        );

        restaurantRequest.setCreatedAt(
                LocalDateTime.now()
        );

        restaurantRequest.setUpdatedAt(
                LocalDateTime.now()
        );

        RestaurantRequestModel savedRequest =
                restaurantRequestRepository.save(
                        restaurantRequest
                );

        return restaurantRequestMapper.toResponse(
                savedRequest
        );
    }

    @Override
    public List<RestaurantRequestResponse> getAllRequests(
            RestaurantRequestStatus status
    ) {
        List<RestaurantRequestModel> requests;

        if (status == null) {
            requests = restaurantRequestRepository.findAll();
        } else {
            requests = restaurantRequestRepository.findByStatus(status);
        }

        return requests
                .stream()
                .map(restaurantRequestMapper::toResponse)
                .toList();
    }

    @Override
    @Transactional
    public RestaurantRequestResponse updateRequestStatus(
            Long id,
            UpdateRestaurantRequestStatusRequest request
    ) {
        // 1. Find the request
        RestaurantRequestModel restaurantRequest =
                restaurantRequestRepository.findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Restaurant request not found"
                                )
                        );

        // 2. Request must still be PENDING
        if (restaurantRequest.getStatus() != RestaurantRequestStatus.PENDING) {
            throw new BadRequestException(
                    "Only pending requests can be updated"
            );
        }

        // 3. Admin can only APPROVE or REJECT
        RestaurantRequestStatus newStatus = request.status();

        if (newStatus == RestaurantRequestStatus.PENDING) {
            throw new BadRequestException(
                    "Admin can only approve or reject a request"
            );
        }

        // 4. Approved: the customer becomes a restaurant owner
        if (newStatus == RestaurantRequestStatus.APPROVED) {
            createRestaurantFromRequest(restaurantRequest);
        }

        // 5. Change the status and save
        restaurantRequest.setStatus(newStatus);
        restaurantRequest.setUpdatedAt(LocalDateTime.now());

        RestaurantRequestModel savedRequest =
                restaurantRequestRepository.save(restaurantRequest);

        return restaurantRequestMapper.toResponse(savedRequest);
    }


    private void createRestaurantFromRequest(
            RestaurantRequestModel restaurantRequest
    ) {
        UserModel user = restaurantRequest.getUser();

        if (restaurantRepository.findByUser(user).isPresent()) {
            throw new BadRequestException(
                    "This user already has a restaurant"
            );
        }

        if (restaurantRepository.existsByEmail(restaurantRequest.getEmail())) {
            throw new BadRequestException(
                    "A restaurant with this email already exists"
            );
        }

        RestaurantModel restaurant = new RestaurantModel();

        restaurant.setUser(user);
        restaurant.setRestaurantName(restaurantRequest.getRestaurantName());
        restaurant.setDescription(restaurantRequest.getDescription());
        restaurant.setRestaurantType(restaurantRequest.getRestaurantType());
        restaurant.setAddress(restaurantRequest.getAddress());
        restaurant.setPhoneNumber(restaurantRequest.getPhoneNumber());
        restaurant.setEmail(restaurantRequest.getEmail());

        restaurantRepository.save(restaurant);

        user.setRole(Role.RESTAURANT);
        userRepository.save(user);
    }
}
