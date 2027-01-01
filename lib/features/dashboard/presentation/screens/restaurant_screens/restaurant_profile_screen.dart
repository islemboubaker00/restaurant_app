import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/account_section.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/edit_restaurant_sheet.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/restaurant_profile_section.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

class RestaurantProfileScreen extends ConsumerWidget {
  const RestaurantProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RefreshIndicator(
      color: seatlyOrange,
      onRefresh: () => ref.read(dashboardProvider.notifier).refreshDashboard(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: AccountSection(),
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: SectionTitle('My restaurant'),
          ),
          const SizedBox(height: 12),
          ref
              .watch(dashboardProvider)
              .when(
                loading: () => const LoadingView(),
                error: (error, _) => ErrorView(
                  error: error,
                  message:
                      'We could not load your restaurant. Please try again.',
                  onRetry: () => ref.invalidate(dashboardProvider),
                ),
                data: (dashboard) {
                  final restaurant = dashboard.user.restaurant;
                  if (restaurant == null) {
                    return const StateMessage(
                      icon: Icons.storefront_outlined,
                      title: 'No restaurant yet',
                      message: 'No restaurant is linked to your account.',
                    );
                  }
                  return Column(
                    children: [
                      RestaurantProfileSection(
                        restaurant: restaurant,
                        onTap: () =>
                            showEditRestaurantSheet(context, restaurant),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: AppCard(
                          child: Column(
                            children: [
                              DetailRow(
                                icon: Icons.phone_outlined,
                                label: 'Phone number',
                                value: restaurant.phoneNumber,
                              ),
                              DetailRow(
                                icon: Icons.mail_outline,
                                label: 'Email',
                                value: restaurant.email,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
        ],
      ),
    );
  }
}
