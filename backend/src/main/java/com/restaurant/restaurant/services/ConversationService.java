package com.restaurant.restaurant.services;
import java.util.List;

import com.restaurant.restaurant.dtos.request.conversation.SendMessageRequest;
import com.restaurant.restaurant.dtos.request.conversation.StartConversationRequest;
import com.restaurant.restaurant.dtos.response.conversation.ConversationDetailsResponse;
import com.restaurant.restaurant.dtos.response.conversation.RestaurantConversationSammaryResponse;
import com.restaurant.restaurant.dtos.response.conversation.UserConversationSammaryResponse;
import com.restaurant.restaurant.dtos.response.conversation.MessageResponse;
import jakarta.transaction.Transactional;

public interface ConversationService {

    ConversationDetailsResponse getConversationById(
            Long conversationId
    );

    @Transactional
    MessageResponse startConversation(
            StartConversationRequest request
    );

    List<MessageResponse> getMessages(
            Long conversationId
    );

    List<UserConversationSammaryResponse> getUserConversations();

    List<RestaurantConversationSammaryResponse>
    getRestaurantConversations();

    MessageResponse sendMessage(
            SendMessageRequest request
    );

    void deleteConversation(
            Long conversationId
    );
}
