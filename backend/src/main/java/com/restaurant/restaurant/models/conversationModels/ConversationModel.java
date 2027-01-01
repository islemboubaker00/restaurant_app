package com.restaurant.restaurant.models.conversationModels;
import java.util.Date;
import java.util.List;

import com.restaurant.restaurant.models.userModels.RestaurantModel;
import com.restaurant.restaurant.models.userModels.UserModel;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.Id;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "Conversations")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ConversationModel {
    @Id
    @GeneratedValue(strategy = jakarta.persistence.GenerationType.IDENTITY)
    private Long id;
    private Date createdAt;
    
    @ManyToOne
    private UserModel user;

    @ManyToOne
    private RestaurantModel restaurant;

    @OneToMany( mappedBy="conversation")
    private List<MessageModel> messages;
}
