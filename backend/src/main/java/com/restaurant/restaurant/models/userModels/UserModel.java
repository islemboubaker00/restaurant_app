package com.restaurant.restaurant.models.userModels;

import java.util.Date;
import java.util.List;

import com.restaurant.restaurant.enums.Role;
import com.restaurant.restaurant.models.RestaurantRequestModel;
import com.restaurant.restaurant.models.conversationModels.ConversationModel;
import com.restaurant.restaurant.models.orderModels.OrderModel;
import com.restaurant.restaurant.models.reservationModels.ReservationModel;
import com.restaurant.restaurant.models.conversationModels.MessageModel;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;



@Entity
@Table(name = "Users")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class UserModel {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true)
    private String userName;
    @Column(unique = true)
    private String email;
    private String password;
    private String phoneNumber;
    @Enumerated(EnumType.STRING)
    private Role role;
    private Date createdAt;
    private Date updatedAt;

    @OneToMany(mappedBy = "user")
    private List<OrderModel> orders;

    @OneToOne(mappedBy = "user")
    private RestaurantRequestModel restaurantRequest;

    @OneToMany(mappedBy = "user")
    private List<ReservationModel> reservations;

    @OneToMany(mappedBy = "user")
    private List<ConversationModel> conversations;

    @OneToMany(mappedBy = "sender")
    private List <MessageModel> messages;
    
    @OneToOne(mappedBy = "user")
    private RestaurantModel restaurant;

}