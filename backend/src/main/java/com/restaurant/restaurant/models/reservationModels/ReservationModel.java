package com.restaurant.restaurant.models.reservationModels;

import java.time.LocalDateTime;

import com.restaurant.restaurant.enums.ReservationStatus;
import com.restaurant.restaurant.models.userModels.RestaurantModel;
import com.restaurant.restaurant.models.userModels.UserModel;

import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


@Entity
@Data
@Table(name = "reservations")
@NoArgsConstructor
@AllArgsConstructor
public class ReservationModel {
    @Id
    @GeneratedValue(strategy=GenerationType.IDENTITY)
    private Long id;
    private String phoneNumber;
    private LocalDateTime reservationDate;
    private int peopleCount;
    @Enumerated(EnumType.STRING)
    private ReservationStatus status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    @ManyToOne
    private UserModel user;

    @ManyToOne
    private RestaurantModel restaurant;

}