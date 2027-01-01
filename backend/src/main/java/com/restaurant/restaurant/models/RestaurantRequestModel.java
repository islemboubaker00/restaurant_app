package com.restaurant.restaurant.models;


import com.restaurant.restaurant.enums.RestaurantRequestStatus;
import com.restaurant.restaurant.enums.RestaurantType;
import com.restaurant.restaurant.models.userModels.UserModel;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(name = "restaurant_requests")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class RestaurantRequestModel {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne
    private UserModel user;

    private String restaurantName;
    private String description;
    private RestaurantType restaurantType;
    private String address;
    private String phoneNumber;
    private String email;

    @Enumerated(EnumType.STRING)
    private RestaurantRequestStatus status;

    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}