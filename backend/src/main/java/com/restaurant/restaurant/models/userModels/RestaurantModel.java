package com.restaurant.restaurant.models.userModels;

import java.util.List;

import com.restaurant.restaurant.enums.RestaurantType;
import com.restaurant.restaurant.models.conversationModels.ConversationModel;
import com.restaurant.restaurant.models.menuModels.MenuCategoryModel;
import com.restaurant.restaurant.models.orderModels.OrderModel;
import com.restaurant.restaurant.models.reservationModels.ReservationModel;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;



@Entity
@Table(name = "restaurants")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class RestaurantModel {
    @Id
    @GeneratedValue(strategy=jakarta.persistence.GenerationType.IDENTITY)
    private Long id;
    private String restaurantName;
    private String description;
    private RestaurantType restaurantType;
    private String address;
    private String phoneNumber;
    private String email;
    private String imageUrl;

    @OneToMany(mappedBy = "restaurant")
    private List<MenuCategoryModel> menuCategories;
    
    @OneToMany(mappedBy = "restaurant")
    private List<OrderModel> orders;

    @OneToMany(mappedBy = "restaurant")
    private List<ReservationModel> reservations;

    @OneToMany(mappedBy = "restaurant")
    private List<ConversationModel> conversations;

    @OneToOne
    @JoinColumn(name = "user_id", nullable = false, unique = true)
    private UserModel user;
}
