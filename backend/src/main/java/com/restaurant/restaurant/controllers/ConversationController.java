package com.restaurant.restaurant.controllers;

import com.restaurant.restaurant.dtos.request.conversation.SendMessageRequest;
import com.restaurant.restaurant.dtos.request.conversation.StartConversationRequest;
import com.restaurant.restaurant.dtos.response.conversation.ConversationDetailsResponse;
import com.restaurant.restaurant.dtos.response.conversation.MessageResponse;
import com.restaurant.restaurant.dtos.response.conversation.RestaurantConversationSammaryResponse;
import com.restaurant.restaurant.dtos.response.conversation.UserConversationSammaryResponse;
import com.restaurant.restaurant.services.ConversationService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/conversations")
@RequiredArgsConstructor
public class ConversationController {

    private final ConversationService conversationService;

    @GetMapping("/{conversationId}")
    public ResponseEntity<ConversationDetailsResponse> getConversationById(
            @PathVariable Long conversationId
    ) {
        return ResponseEntity.ok(
                conversationService.getConversationById(conversationId)
        );
    }

    @GetMapping("/{conversationId}/messages")
    public ResponseEntity<List<MessageResponse>> getMessages(
            @PathVariable Long conversationId
    ) {
        return ResponseEntity.ok(
                conversationService.getMessages(conversationId)
        );
    }

    @PostMapping
    public ResponseEntity<MessageResponse> startConversation(
            @Valid @RequestBody StartConversationRequest request
    ) {
        return ResponseEntity.ok(
                conversationService.startConversation(request)
        );
    }

    @GetMapping("/my")
    public ResponseEntity<List<UserConversationSammaryResponse>> getUserConversations() {
        return ResponseEntity.ok(
                conversationService.getUserConversations()
        );
    }

    @GetMapping("/restaurant/{restaurantId}")
    public ResponseEntity<List<RestaurantConversationSammaryResponse>>
    getRestaurantConversations() {
        return ResponseEntity.ok(
                conversationService.getRestaurantConversations()
        );
    }

    @PostMapping("/messages")
    public ResponseEntity<MessageResponse> sendMessage(
            @Valid @RequestBody SendMessageRequest request
    ) {
        return ResponseEntity.ok(
                conversationService.sendMessage(request)
        );
    }

    @DeleteMapping("/{conversationId}")
    public ResponseEntity<Void> deleteConversation(
            @PathVariable Long conversationId
    ) {
        conversationService.deleteConversation(conversationId);
        return ResponseEntity.noContent().build();
    }
}