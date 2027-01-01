package com.restaurant.restaurant.repositories.conversationRepositories;
import org.springframework.data.jpa.repository.JpaRepository;

import com.restaurant.restaurant.models.conversationModels.ConversationModel;

import java.util.List;
import java.util.Optional;


public interface ConversationRepository extends JpaRepository<ConversationModel, Long> {
    boolean existsByRestaurantIdAndUserId(Long restaurantId, Long userId);
    Optional<ConversationModel> findByRestaurantIdAndUserId(
            Long restaurantId,
            Long userId);
    List<ConversationModel> findRecentConversationsByUserId(Long userId);
    List<ConversationModel> findByRestaurantUserId(Long userId);
}