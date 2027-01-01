import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/restaurant_cart.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/list_restaurant_provider.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

class CostumerSearchScreen extends ConsumerStatefulWidget {
  const CostumerSearchScreen({super.key});

  @override
  ConsumerState<CostumerSearchScreen> createState() =>
      _CostumerSearchScreenState();
}

class _CostumerSearchScreenState extends ConsumerState<CostumerSearchScreen> {
  String _query = '';
  RestaurantType? _type;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            textInputAction: TextInputAction.search,
            onChanged: (value) =>
                setState(() => _query = value.trim().toLowerCase()),
            decoration: const InputDecoration(
              hintText: 'Search by name or address',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              for (final type in [null, ...RestaurantType.values])
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(
                      type == null ? 'All' : formatRestaurantType(type),
                    ),
                    selected: _type == type,
                    labelStyle: const TextStyle(color: seatlyBrown),
                    checkmarkColor: seatlyBrown,
                    side: const BorderSide(color: Color(0xFFEADDD5)),
                    selectedColor: seatlyOrange.withValues(alpha: 0.2),
                    backgroundColor: seatlyWhite,
                    onSelected: (_) => setState(() => _type = type),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: ref
              .watch(getAllRestaurantProvider)
              .when(
                loading: () => const LoadingView(),
                error: (error, _) => ErrorView(
                  error: error,
                  message:
                      'We could not load the restaurants. Please try again.',
                  onRetry: () => ref.invalidate(getAllRestaurantProvider),
                ),
                data: (restaurants) {
                  final results = restaurants
                      .where(
                        (r) =>
                            (_type == null || r.restaurantType == _type) &&
                            ('${r.name} ${r.address}'.toLowerCase().contains(
                              _query,
                            )),
                      )
                      .toList();
                  if (results.isEmpty) {
                    return const StateMessage(
                      icon: Icons.search_off_rounded,
                      title: 'No results',
                      message: 'Try another name, address or category.',
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 16),
                    itemBuilder: (_, index) => RestaurantCart(
                      restaurant: results[index],
                      tab: AppRoutes.search,
                    ),
                  );
                },
              ),
        ),
      ],
    );
  }
}
