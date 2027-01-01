package com.restaurant.restaurant.dtos.response.dashboard;

import com.restaurant.restaurant.dtos.response.user.UserResponse;

import java.util.List;

public record DashboardResponse(
        UserResponse user,
        List<ReservationSummaryResponse> upcomingReservations,
        List<OrderSummaryResponse> activeOrders,
        List<ConversationSummaryResponse> recentConversations
) {}
