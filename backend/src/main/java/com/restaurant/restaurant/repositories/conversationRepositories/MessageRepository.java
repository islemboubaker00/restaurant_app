package com.restaurant.restaurant.repositories.conversationRepositories;
import com.restaurant.restaurant.dtos.response.conversation.MessageResponse;
import org.springframework.data.jpa.repository.JpaRepository;

import com.restaurant.restaurant.models.conversationModels.MessageModel;
import  java.util.List;

public interface MessageRepository extends JpaRepository<MessageModel, Long> {
    public List<MessageModel> getMessagesByConversationId(Long conversationId);
}
