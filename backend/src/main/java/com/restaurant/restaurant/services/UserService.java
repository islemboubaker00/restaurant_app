package com.restaurant.restaurant.services;

import java.util.List;

import com.restaurant.restaurant.dtos.request.auth.LoginRequest;
import com.restaurant.restaurant.dtos.request.auth.RegisterRequest;
import com.restaurant.restaurant.dtos.request.user.UpdateUserRequest;
import com.restaurant.restaurant.dtos.response.auth.LoginResponse;
import com.restaurant.restaurant.dtos.response.dashboard.DashboardResponse;
import com.restaurant.restaurant.dtos.response.user.UserResponse;

public interface UserService {
    UserResponse register(RegisterRequest userRequest);
    LoginResponse login(LoginRequest loginRequest);
    UserResponse getCurrentUser();
    UserResponse updateCurrentUser(UpdateUserRequest userRequest);
    List<UserResponse> getAllUsers();
    void deleteUser(Long id);
    DashboardResponse getDashboard();
}