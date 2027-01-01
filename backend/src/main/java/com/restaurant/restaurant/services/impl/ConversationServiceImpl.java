package com.restaurant.restaurant.services.impl;

import java.time.LocalDateTime;
import java.util.Date;
import java.util.List;

import com.restaurant.restaurant.dtos.request.conversation.StartConversationRequest;
import com.restaurant.restaurant.dtos.response.conversation.RestaurantConversationSammaryResponse;
import com.restaurant.restaurant.models.userModels.RestaurantModel;
import com.restaurant.restaurant.models.userModels.UserModel;
import com.restaurant.restaurant.models.conversationModels.MessageModel;
import com.restaurant.restaurant.repositories.RestaurantRepository;
import com.restaurant.restaurant.repositories.UserRepository;
import com.restaurant.restaurant.repositories.conversationRepositories.MessageRepository;
import com.restaurant.restaurant.security.CurrentUserService;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;

import com.restaurant.restaurant.dtos.request.conversation.SendMessageRequest;
import com.restaurant.restaurant.dtos.response.conversation.ConversationDetailsResponse;
import com.restaurant.restaurant.dtos.response.conversation.UserConversationSammaryResponse;
import com.restaurant.restaurant.dtos.response.conversation.MessageResponse;
import com.restaurant.restaurant.exceptions.ResourceNotFoundException;
import com.restaurant.restaurant.exceptions.BadRequestException;
import com.restaurant.restaurant.models.conversationModels.ConversationModel;
import com.restaurant.restaurant.repositories.conversationRepositories.ConversationRepository;
import com.restaurant.restaurant.services.ConversationService;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class ConversationServiceImpl implements ConversationService {

    private final ConversationRepository conversationRepository;
    private final MessageRepository messageRepository;
    private final UserRepository userRepository;
    private final RestaurantRepository restaurantRepository;
    private final CurrentUserService currentUserService;


    @Override
    public ConversationDetailsResponse getConversationById(Long conversationId) {

        ConversationModel conversation =
                conversationRepository.findById(conversationId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Conversation not found"
                                )
                        );

        Long currentUserId = currentUserService.getCurrentUserId();

        boolean isUser =
                conversation.getUser().getId().equals(currentUserId);

        boolean isRestaurant =
                conversation.getRestaurant()
                        .getUser()
                        .getId()
                        .equals(currentUserId);

        if (!isUser && !isRestaurant) {
            throw new BadRequestException(
                    "You are not a participant in this conversation"
            );
        }

        List<MessageResponse> messageResponses =
                conversation.getMessages()
                        .stream()
                        .map(message -> new MessageResponse(
                                message.getId(),
                                message.getMessage(),
                                message.getSender().getUserName(),
                                message.getSender().getId(),
                                message.getCreatedAt(),
                                message.getReadAt()
                        ))
                        .toList();

        return new ConversationDetailsResponse(
                conversation.getId(),
                conversation.getRestaurant().getId(),
                conversation.getRestaurant().getRestaurantName(),
                messageResponses
        );
    }

    @Transactional
    @Override
    public MessageResponse startConversation(
            StartConversationRequest request
    ) {

        Long currentUserId =
                currentUserService.getCurrentUserId();

        UserModel user =
                userRepository.findById(currentUserId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "User not found"
                                )
                        );

        RestaurantModel restaurant =
                restaurantRepository.findById(request.restaurantId())
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Restaurant not found"
                                )
                        );

        ConversationModel conversation =
                conversationRepository
                        .findByRestaurantIdAndUserId(
                                restaurant.getId(),
                                user.getId()
                        )
                        .orElseGet(() -> {

                            ConversationModel newConversation =
                                    new ConversationModel();

                            newConversation.setUser(user);
                            newConversation.setRestaurant(restaurant);
                            newConversation.setCreatedAt(new Date());

                            return conversationRepository.save(
                                    newConversation
                            );
                        });

        return saveMessage(
                conversation,
                user,
                request.message()
        );
    }

    @Override
    public List<MessageResponse> getMessages(Long conversationId) {

        getAuthorizedConversation(conversationId);

        return messageRepository
                .getMessagesByConversationId(conversationId)
                .stream()
                .map(message -> new MessageResponse(
                        message.getId(),
                        message.getMessage(),
                        message.getSender().getUserName(),
                        message.getSender().getId(),
                        message.getCreatedAt(),
                        message.getReadAt()
                ))
                .toList();
    }


    @Override
    public List<UserConversationSammaryResponse> getUserConversations() {

        Long userId = currentUserService.getCurrentUserId();

        UserModel user =
                userRepository.findById(userId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "User not found"
                                )
                        );

        List<ConversationModel> conversationModels =
                user.getConversations();

        return conversationModels.stream()
                .map(conversationModel ->
                        new UserConversationSammaryResponse(
                                conversationModel.getId(),
                                conversationModel.getRestaurant().getId(),
                                conversationModel.getRestaurant()
                                        .getRestaurantName(),
                                conversationModel.getMessages()
                                        .getLast()
                                        .getMessage(),
                                conversationModel.getMessages()
                                        .getLast()
                                        .getReadAt()
                        )
                )
                .toList();
    }


    @Override
    public List<RestaurantConversationSammaryResponse>
    getRestaurantConversations() {

        Long currentUserId =
                currentUserService.getCurrentUserId();

        UserModel user =
                userRepository.findById(currentUserId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "User not found"
                                )
                        );

        RestaurantModel restaurant =
                restaurantRepository.findByUser(user)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Restaurant not found"
                                )
                        );

        List<ConversationModel> conversationModels =
                restaurant.getConversations();

        return conversationModels.stream()
                .map(conversationModel ->
                        new RestaurantConversationSammaryResponse(
                                conversationModel.getId(),
                                conversationModel.getUser().getId(),
                                conversationModel.getUser().getUserName(),
                                conversationModel.getMessages()
                                        .getLast()
                                        .getMessage(),
                                conversationModel.getMessages()
                                        .getLast()
                                        .getReadAt()
                        )
                )
                .toList();
    }


    @Override
    @Transactional
    public MessageResponse sendMessage(
            SendMessageRequest request
    ) {

        Long currentUserId =
                currentUserService.getCurrentUserId();

        UserModel sender =
                userRepository.findById(currentUserId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "User not found"
                                )
                        );

        ConversationModel conversation =
                conversationRepository.findById(
                        request.conversationId()
                ).orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Conversation not found"
                        )
                );

        boolean isConversationUser =
                conversation.getUser()
                        .getId()
                        .equals(currentUserId);

        boolean isRestaurantOwner =
                conversation.getRestaurant()
                        .getUser()
                        .getId()
                        .equals(currentUserId);

        if (!isConversationUser && !isRestaurantOwner) {
            throw new BadRequestException(
                    "You are not allowed to send a message in this conversation"
            );
        }

        return saveMessage(
                conversation,
                sender,
                request.message()
        );
    }


    @Override
    @Transactional
    public void deleteConversation(Long conversationId) {

        ConversationModel conversation =
                conversationRepository.findById(conversationId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Conversation not found"
                                )
                        );

        Long currentUserId =
                currentUserService.getCurrentUserId();

        boolean isUser =
                conversation.getUser()
                        .getId()
                        .equals(currentUserId);

        boolean isRestaurant =
                conversation.getRestaurant()
                        .getUser()
                        .getId()
                        .equals(currentUserId);

        if (!isUser && !isRestaurant) {
            throw new BadRequestException(
                    "You are not allowed to delete this conversation"
            );
        }

        conversationRepository.delete(conversation);
    }

    private MessageResponse saveMessage(
            ConversationModel conversation,
            UserModel sender,
            String text
    ) {

        MessageModel message = new MessageModel();

        message.setMessage(text);
        message.setSender(sender);
        message.setConversation(conversation);
        message.setCreatedAt(LocalDateTime.now());

        MessageModel savedMessage =
                messageRepository.save(message);

        return new MessageResponse(
                savedMessage.getId(),
                savedMessage.getMessage(),
                savedMessage.getSender().getUserName(),
                savedMessage.getSender().getId(),
                savedMessage.getCreatedAt(),
                savedMessage.getReadAt()
        );
    }

    private void getAuthorizedConversation(Long conversationId) {

        ConversationModel conversation =
                conversationRepository.findById(conversationId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Conversation not found"
                                ));

        Long currentUserId =
                currentUserService.getCurrentUserId();

        boolean isUser =
                conversation.getUser().getId()
                        .equals(currentUserId);

        boolean isRestaurant =
                conversation.getRestaurant()
                        .getUser()
                        .getId()
                        .equals(currentUserId);

        if (!isUser && !isRestaurant) {
            throw new BadRequestException(
                    "You are not a participant in this conversation"
            );
        }
    }
}