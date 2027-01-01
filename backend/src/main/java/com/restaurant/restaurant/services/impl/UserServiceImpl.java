package com.restaurant.restaurant.services.impl;

import java.time.LocalDateTime;
import com.restaurant.restaurant.enums.OrderStatus;
import com.restaurant.restaurant.models.conversationModels.ConversationModel;
import com.restaurant.restaurant.models.orderModels.OrderModel;
import com.restaurant.restaurant.models.reservationModels.ReservationModel;
import java.util.List;

import com.restaurant.restaurant.dtos.response.dashboard.ConversationSummaryResponse;
import com.restaurant.restaurant.dtos.response.dashboard.DashboardResponse;
import com.restaurant.restaurant.dtos.response.dashboard.OrderSummaryResponse;
import com.restaurant.restaurant.dtos.response.dashboard.ReservationSummaryResponse;
import com.restaurant.restaurant.enums.Role;
import com.restaurant.restaurant.exceptions.InvalidCredentialsException;
import com.restaurant.restaurant.mappers.UserMapper;
import com.restaurant.restaurant.repositories.conversationRepositories.ConversationRepository;
import com.restaurant.restaurant.repositories.orderRepositories.OrderRepository;
import com.restaurant.restaurant.repositories.reservationRepositories.ReservationRepository;
import com.restaurant.restaurant.security.CurrentUserService;
import com.restaurant.restaurant.security.jwt.JwtService;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.restaurant.restaurant.dtos.request.auth.LoginRequest;
import com.restaurant.restaurant.dtos.request.auth.RegisterRequest;
import com.restaurant.restaurant.dtos.request.user.UpdateUserRequest;
import com.restaurant.restaurant.dtos.response.auth.LoginResponse;
import com.restaurant.restaurant.dtos.response.user.UserResponse;
import com.restaurant.restaurant.exceptions.ResourceNotFoundException;
import com.restaurant.restaurant.exceptions.UserAlreadyExistsException;
import com.restaurant.restaurant.models.userModels.UserModel;
import com.restaurant.restaurant.repositories.UserRepository;
import com.restaurant.restaurant.services.UserService;

@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {
    private final UserMapper userMapper;
    private final OrderRepository orderRepository;
    private final ReservationRepository reservationRepository;
    private final ConversationRepository conversationRepository;
    private final UserRepository userRepository;
    private final AuthenticationManager authenticationManager;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final CurrentUserService currentUserService;

    @Override
    public void deleteUser(Long id) {
        UserModel user = userRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "User not found with id: " + id
                        )
                );

        userRepository.delete(user);
    }

    @Override
    @Transactional
    public DashboardResponse getDashboard() {

        Long userId = currentUserService.getCurrentUserId();

        UserModel user = userRepository.findById(userId)
                .orElseThrow(() ->
                        new ResourceNotFoundException("User not found"));

        boolean isOwner = user.getRole() == Role.RESTAURANT;

        LocalDateTime now = LocalDateTime.now();

        List<OrderStatus> activeStatuses = List.of(
                OrderStatus.PENDING,
                OrderStatus.ACCEPTED,
                OrderStatus.PREPARED
        );

        List<ReservationModel> upcomingReservations = isOwner
                ? reservationRepository
                        .findByRestaurantUserIdAndReservationDateAfter(userId, now)
                : reservationRepository
                        .findByUserIdAndReservationDateAfter(userId, now);

        List<OrderModel> activeOrders = isOwner
                ? orderRepository
                        .findByRestaurantUserIdAndOrderStatusIn(userId, activeStatuses)
                : orderRepository
                        .findByUserIdAndOrderStatusIn(userId, activeStatuses);

        List<ConversationModel> recentConversations = isOwner
                ? conversationRepository.findByRestaurantUserId(userId)
                : conversationRepository.findRecentConversationsByUserId(userId);

        // Get upcoming reservations
        List<ReservationSummaryResponse> reservations = upcomingReservations.stream()
                .map(reservation ->
                        new ReservationSummaryResponse(
                            reservation.getId(),
                            reservation.getRestaurant().getId(),
                            reservation.getRestaurant().getRestaurantName(),
                            reservation.getReservationDate(),
                            reservation.getPeopleCount(),
                            reservation.getStatus()
                )).toList();

        // Get active orders
        List<OrderSummaryResponse> orders = activeOrders.stream().map(order ->
                        new OrderSummaryResponse(
                                order.getId(),
                                order.getRestaurant().getId(),
                                order.getRestaurant().getRestaurantName(),
                                order.getOrderStatus(),
                                order.getTotalPrice(),
                                order.getCreatedAt()

                )).toList();

        // Get recent conversations
        List<ConversationSummaryResponse> conversations = recentConversations.stream()
                // getLast() crashes on a conversation without messages
                .filter(conversation -> !conversation.getMessages().isEmpty())
                .map(conversation ->
                        new ConversationSummaryResponse(
                                conversation.getId(),
                                conversation.getRestaurant().getId(),
                                conversation.getRestaurant().getRestaurantName(),
                                conversation.getMessages().getLast().getMessage(),
                                conversation.getMessages().getLast().getCreatedAt(),
                                conversation.getMessages().getLast().getReadAt()
                        )).toList();

        UserResponse userResponse= userMapper.toResponse(user);
        return new DashboardResponse(
                userResponse,
                reservations,
                orders,
                conversations
        );
    }

    @Override
    public UserResponse getCurrentUser() {
        Long userId = currentUserService.getCurrentUser().getId();
        UserModel user = userRepository.findById(userId)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "User not found with id: " + userId
                        )
                );

        return userMapper.toResponse(user);
    }

    @Override
    public List<UserResponse> getAllUsers() {

        List<UserModel> users = userRepository.findAll();

        return users.stream()
                .map(userMapper::toResponse)
                .toList();
    }

    @Override
    public LoginResponse login(LoginRequest loginRequest) {

        Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(
                        loginRequest.email(),
                        loginRequest.password()
                )
        );

        UserDetails userDetails =
                (UserDetails) authentication.getPrincipal();

        String token = jwtService.generateToken(userDetails);

        UserModel user = userRepository.findByEmail(loginRequest.email())
                .orElseThrow(() ->
                        new InvalidCredentialsException("Invalid email or password")
                );

        UserResponse userResponse = userMapper.toResponse(user);
        return new LoginResponse(
                token,
                userResponse
        );
    }

    @Override
    @Transactional
    public UserResponse register(RegisterRequest userRequest) {

        if (userRepository.existsByEmail(userRequest.email())) {
            throw new UserAlreadyExistsException(
                    "User already exists with email: "
                            + userRequest.email()
            );
        }
        UserModel user = new UserModel();
        user.setUserName(userRequest.userName());
        user.setEmail(userRequest.email());
        user.setPassword(
                passwordEncoder.encode(userRequest.password())
        );
        user.setRole(Role.CUSTOMER);
        user.setPhoneNumber(userRequest.number());
        UserModel savedUser = userRepository.save(user);
        return userMapper.toResponse(user);
    }

    @Override
    @Transactional
    public UserResponse updateCurrentUser(
            UpdateUserRequest userRequest
    ) {
        Long userId = currentUserService.getCurrentUser().getId();
        UserModel user = userRepository.findById(userId)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "User not found with id: " + userId
                        )
                );

        // Two users with the same email would break login for both
        if (!userRequest.email().equals(user.getEmail())
                && userRepository.existsByEmail(userRequest.email())) {
            throw new UserAlreadyExistsException(
                    "User already exists with email: "
                            + userRequest.email()
            );
        }

        user.setUserName(userRequest.username());
        user.setEmail(userRequest.email());
        user.setPassword(passwordEncoder.encode(userRequest.password()));
        user.setPhoneNumber(userRequest.phoneNumber());

        UserModel updatedUser = userRepository.save(user);

        return userMapper.toResponse(user);
    }
}