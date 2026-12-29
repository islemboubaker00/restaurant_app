import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';

import 'package:reestaurant_app/features/menu/presentation/providers/menu_category_providers.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_entity.dart';

import '../../../menu/domain/entities/menu_category.dart';

class OrderScreen extends ConsumerStatefulWidget {
  final OrderEntity order;

  const OrderScreen({super.key, required this.order});

  @override
  ConsumerState<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends ConsumerState<OrderScreen> {
  // Local menu selection.
  // The key identifies a menu item by its category and item indexes.
  final Map<String, int> _selectedItems = {};

  int get _totalSelected {
    return _selectedItems.values.fold(0, (total, count) => total + count);
  }

  String _itemKey(int categoryIndex, int itemIndex) {
    return '$categoryIndex-$itemIndex';
  }

  void _addItem(int categoryIndex, int itemIndex) {
    final key = _itemKey(categoryIndex, itemIndex);

    setState(() {
      _selectedItems[key] = (_selectedItems[key] ?? 0) + 1;
    });
  }

  void _removeItem(int categoryIndex, int itemIndex) {
    final key = _itemKey(categoryIndex, itemIndex);

    setState(() {
      final currentCount = _selectedItems[key] ?? 0;

      if (currentCount <= 1) {
        _selectedItems.remove(key);
      } else {
        _selectedItems[key] = currentCount - 1;
      }
    });
  }

  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final menuAsync = ref.watch(listMenuCategoryProvider);

    return Scaffold(
      backgroundColor: seatlyCream,
      body: menuAsync.when(
        data: (List<MenuCategory>? categories) {
          final menuCategories = categories ?? [];

          return RefreshIndicator(
            color: seatlyOrange,
            onRefresh: () async {
              await ref.refresh(listMenuCategoryProvider.future);
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                // Restaurant header
                SliverAppBar(
                  expandedHeight: 220,
                  pinned: true,
                  elevation: 0,
                  backgroundColor: seatlyBrown,
                  foregroundColor: Colors.white,
                  title: const Text(
                    'Order',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [seatlyBrown, Color(0xFF74270D)],
                        ),
                      ),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 85, 24, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    Icons.restaurant,
                                    color: seatlyOrange,
                                    size: 20,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'YOUR DINING EXPERIENCE',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                      letterSpacing: 1.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                order.restaurantName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 27,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Explore the menu and choose your favorites.',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Order information
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                    child: _buildOrderCard(order),
                  ),
                ),

                // Menu heading
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Explore the menu',
                              style: TextStyle(
                                color: seatlyBrown,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Choose what you would like to enjoy.',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: seatlyOrange.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${menuCategories.length} categories',
                            style: const TextStyle(
                              color: seatlyBrown,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Menu categories
                if (menuCategories.isEmpty)
                  SliverToBoxAdapter(child: _buildEmptyMenu())
                else
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate((
                        context,
                        categoryIndex,
                      ) {
                        final category = menuCategories[categoryIndex];

                        return _buildCategoryCard(
                          category: category,
                          categoryIndex: categoryIndex,
                        );
                      }, childCount: menuCategories.length),
                    ),
                  ),

                // Bottom spacing
                const SliverToBoxAdapter(child: SizedBox(height: 120)),
              ],
            ),
          );
        },
        loading: () =>
            const Center(child: CircularProgressIndicator(color: seatlyOrange)),
        error: (error, stackTrace) {
          return _buildErrorState(error.toString());
        },
      ),

      // Selected items summary
      bottomNavigationBar: _totalSelected > 0 ? _buildSelectionSummary() : null,
    );
  }

  // ---------------------------------------------------------------------------
  // ORDER CARD
  // ---------------------------------------------------------------------------

  Widget _buildOrderCard(OrderEntity order) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: seatlyBrown.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Your order',
                  style: TextStyle(
                    color: seatlyBrown,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: seatlyOrange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  order.orderStatus.name,
                  style: const TextStyle(
                    color: seatlyBrown,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: _orderDetail(
                  icon: Icons.calendar_month_outlined,
                  label: 'DATE',
                  value: _formatDate(order.updatedAt),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Expanded(
                child: _orderDetail(
                  icon: Icons.monetization_on,
                  label: 'GUESTS',
                  value: '${order.totalPrice} Euro',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _orderDetail(
                  icon: Icons.description,
                  label: 'Description',
                  value: order.description,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _orderDetail({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: seatlyCream,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: seatlyOrange, size: 19),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.black45,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.7,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                maxLines: 7,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: seatlyBrown,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // MENU CATEGORY
  // ---------------------------------------------------------------------------

  Widget _buildCategoryCard({
    required MenuCategory category,
    required int categoryIndex,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: seatlyBrown.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          leading: Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: seatlyOrange.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.restaurant_menu_rounded,
              color: seatlyOrange,
              size: 21,
            ),
          ),
          title: Text(
            category.name,
            style: const TextStyle(
              color: seatlyBrown,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            '${category.menuItems.length} items',
            style: const TextStyle(color: Colors.black45, fontSize: 12),
          ),
          iconColor: seatlyOrange,
          collapsedIconColor: seatlyBrown,
          children: [
            if (category.menuItems.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'No items available in this category.',
                  style: TextStyle(color: Colors.black54),
                ),
              )
            else
              ...List.generate(category.menuItems.length, (itemIndex) {
                final item = category.menuItems[itemIndex];
                final key = _itemKey(categoryIndex, itemIndex);
                final quantity = _selectedItems[key] ?? 0;

                return _buildMenuItem(
                  name: item.name,
                  quantity: quantity,
                  onAdd: () => _addItem(categoryIndex, itemIndex),
                  onRemove: () => _removeItem(categoryIndex, itemIndex),
                );
              }),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // MENU ITEM
  // ---------------------------------------------------------------------------

  Widget _buildMenuItem({
    required String name,
    required int quantity,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: seatlyCream,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.fastfood_outlined,
              color: seatlyOrange,
              size: 19,
            ),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                color: seatlyBrown,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          if (quantity == 0)
            InkWell(
              onTap: onAdd,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: seatlyOrange,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.add, color: Colors.white, size: 16),
                    SizedBox(width: 3),
                    Text(
                      'Add',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            Row(
              children: [
                _quantityButton(icon: Icons.remove, onTap: onRemove),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    '$quantity',
                    style: const TextStyle(
                      color: seatlyBrown,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                _quantityButton(icon: Icons.add, onTap: onAdd),
              ],
            ),
        ],
      ),
    );
  }

  Widget _quantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 29,
        height: 29,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: seatlyOrange.withValues(alpha: 0.3)),
        ),
        child: Icon(icon, size: 16, color: seatlyBrown),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // SELECTION SUMMARY
  // ---------------------------------------------------------------------------

  Widget _buildSelectionSummary() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: seatlyBrown.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: seatlyOrange.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                color: seatlyOrange,
              ),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$_totalSelected selected',
                    style: const TextStyle(
                      color: seatlyBrown,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Your menu selection',
                    style: TextStyle(color: Colors.black45, fontSize: 11),
                  ),
                ],
              ),
            ),

            // This is a local selection summary, not an order submission.
            // Connect it to your order/order workflow when ready.
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Your menu selection is ready to be connected to the order process.',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: seatlyBrown,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              child: const Text(
                'Continue',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // EMPTY STATE
  // ---------------------------------------------------------------------------

  Widget _buildEmptyMenu() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 30, 30, 50),
      child: Column(
        children: [
          Container(
            width: 85,
            height: 85,
            decoration: BoxDecoration(
              color: seatlyOrange.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.restaurant_menu_rounded,
              size: 38,
              color: seatlyOrange,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'No menu available',
            style: TextStyle(
              color: seatlyBrown,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'The restaurant has not added any menu categories yet.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54, fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // ERROR STATE
  // ---------------------------------------------------------------------------

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded, color: seatlyOrange, size: 55),
            const SizedBox(height: 18),
            const Text(
              'Something went wrong',
              style: TextStyle(
                color: seatlyBrown,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'We could not load the restaurant menu. Please try again.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                ref.invalidate(listMenuCategoryProvider);
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Try again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: seatlyBrown,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
