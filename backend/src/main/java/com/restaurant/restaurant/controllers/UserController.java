package com.restaurant.restaurant.controllers;

import com.restaurant.restaurant.dtos.request.user.UpdateUserRequest;
import com.restaurant.restaurant.dtos.response.dashboard.DashboardResponse;
import com.restaurant.restaurant.dtos.response.user.UserResponse;
import com.restaurant.restaurant.services.UserService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
@RestController
@RequestMapping("/users")
@RequiredArgsConstructor
public class UserController {

    private final UserService userService;

    @GetMapping("/me")
    public ResponseEntity<UserResponse> getCurrentUser() {
        return ResponseEntity.ok(
                userService.getCurrentUser()
        );
    }

    @GetMapping("/me/dashboard")
    public ResponseEntity<DashboardResponse> getDashboard() {
        return ResponseEntity.ok(
                userService.getDashboard()
        );
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteById(@PathVariable Long id) {
        userService.deleteUser(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping
    public ResponseEntity<List<UserResponse>> getAllUsers() {
        return ResponseEntity.ok(
                userService.getAllUsers()
        );
    }

    @PutMapping("/{id}")
    public ResponseEntity<UserResponse> updateUser(
            @Valid @RequestBody UpdateUserRequest userRequest
    ) {
        return ResponseEntity.ok(
                userService.updateCurrentUser(userRequest)
        );
    }
}