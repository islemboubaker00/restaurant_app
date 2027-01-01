import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_item.dart';
import 'package:reestaurant_app/features/menu/presentation/providers/menu_category_providers.dart';
import 'package:reestaurant_app/features/menu/presentation/widgets/menu_category_tile.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_item.dart';
import 'package:reestaurant_app/features/order/presentation/providers/order_provider.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/restaurant_by_id_provider.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';
import 'package:reestaurant_app/features/reusable_widgets/loading_button.dart';
import 'package:reestaurant_app/features/reusable_widgets/text_form_field.dart';

/// Lets the user pick menu items and send the order.
class CreateOrderScreen extends ConsumerStatefulWidget {
  final int restaurantId;

  const CreateOrderScreen({super.key, required this.restaurantId});

  @override
  ConsumerState<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends ConsumerState<CreateOrderScreen> {
  final _noteController = TextEditingController();

  /// Quantity per item.
  final _cart = <MenuItem, int>{};

  int get _itemCount => _cart.values.fold(0, (sum, count) => sum + count);

  num get _total => _cart.entries.fold<num>(
    0,
    (sum, entry) => sum + entry.key.price * entry.value,
  );

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _setQuantity(MenuItem item, int quantity) => setState(() {
    if (quantity <= 0) {
      _cart.remove(item);
    } else {
      _cart[item] = quantity;
    }
  });

  Future<void> _submit() async {
    await ref
        .read(orderProvider.notifier)
        .createOrder(
          [
            for (final MapEntry(key: item, value: quantity) in _cart.entries)
              OrderItem(
                id: 0, // Assigned by the server.
                name: item.name,
                quantity: quantity,
                menuItemId: item.id,
                price: item.price,
              ),
          ],
          widget.restaurantId,
          _noteController.text.trim(),
        );
    if (!mounted) return;

    switch (ref.read(orderProvider)) {
      case AsyncError(:final error):
        showAppSnackBar(
          context,
          friendlyError(error, 'Your order failed. Please try again.'),
          isError: true,
        );
      case AsyncData():
        ref.invalidate(dashboardProvider);
        showAppSnackBar(context, 'Your order was sent!');
        context.go(AppRoutes.profile);
      default:
    }
  }

  @override
  Widget build(BuildContext context) {
    final restaurant = ref
        .watch(restaurantByIdProvider(widget.restaurantId))
        .value;

    return Scaffold(
      appBar: AppBar(title: const Text('Order food')),
      body: ref
          .watch(listMenuCategoryProvider(widget.restaurantId))
          .when(
            loading: () => const LoadingView(),
            error: (error, _) => ErrorView(
              error: error,
              message: 'We could not load the menu. Please try again.',
              onRetry: () => ref.invalidate(listMenuCategoryProvider(widget.restaurantId)),
            ),
            data: (categories) => categories.isEmpty
                ? const StateMessage(
                    icon: Icons.menu_book_outlined,
                    title: 'No menu yet',
                    message: 'There is nothing to order here for now.',
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      HeaderBanner(
                        icon: Icons.shopping_bag_outlined,
                        title: restaurant?.name ?? 'Your order',
                        subtitle: 'Choose what you would like to enjoy.',
                      ),
                      const SizedBox(height: 20),
                      for (final (index, category) in categories.indexed)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: MenuCategoryTile(
                            category: category,
                            initiallyExpanded: index == 0,
                            itemTrailing: (item) => _QuantityPicker(
                              quantity: _cart[item] ?? 0,
                              enabled: item.isAvailable,
                              onChanged: (value) => _setQuantity(item, value),
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                      CustomTextFormField(
                        controller: _noteController,
                        labelText: 'Note for the restaurant (optional)',
                        hintText: 'e.g. No onions, please',
                        keyboardType: TextInputType.multiline,
                        maxLines: 3,
                      ),
                    ],
                  ),
          ),
      bottomNavigationBar: _cart.isEmpty
          ? null
          : Container(
              color: seatlyWhite,
              padding: const EdgeInsets.all(16),
              child: SafeArea(
                top: false,
                child: LoadingButton(
                  label:
                      'Order $_itemCount ${_itemCount == 1 ? 'item' : 'items'}'
                      ' - ${formatPrice(_total)}',
                  isLoading: ref.watch(orderProvider).isLoading,
                  onPressed: _submit,
                ),
              ),
            ),
    );
  }
}

class _QuantityPicker extends StatelessWidget {
  final int quantity;
  final bool enabled;
  final ValueChanged<int> onChanged;

  const _QuantityPicker({
    required this.quantity,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (quantity > 0) ...[
        IconButton(
          tooltip: 'Remove one',
          onPressed: () => onChanged(quantity - 1),
          icon: const Icon(Icons.remove_circle_outline, color: seatlyBrown),
        ),
        Text('$quantity', style: Theme.of(context).textTheme.titleMedium),
      ],
      IconButton(
        tooltip: 'Add one',
        onPressed: enabled ? () => onChanged(quantity + 1) : null,
        color: seatlyOrange,
        icon: const Icon(Icons.add_circle),
      ),
    ],
  );
}
