import 'package:flutter/material.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_item.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';

/// Expandable menu category with its items.
class MenuCategoryTile extends StatelessWidget {
  final MenuCategory category;
  final bool initiallyExpanded;

  /// Control shown at the end of each item, such as a quantity picker.
  final Widget Function(MenuItem item)? itemTrailing;

  /// Shown under the items.
  final Widget? footer;

  const MenuCategoryTile({
    super.key,
    required this.category,
    this.initiallyExpanded = false,
    this.itemTrailing,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final count = category.menuItems.length;
    return AppCard(
      padding: EdgeInsets.zero,
      child: ExpansionTile(
        key: PageStorageKey('menu-category-${category.id}'),
        initiallyExpanded: initiallyExpanded,
        shape: const Border(),
        iconColor: seatlyOrange,
        collapsedIconColor: seatlyBrown,
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        leading: Container(
          width: 44,
          height: 44,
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
        title: Text(category.name, style: textTheme.titleMedium),
        subtitle: Text(count == 1 ? '1 item' : '$count items'),
        children: [
          if (category.menuItems.isEmpty)
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text('No items in this category yet.'),
            ),
          for (final item in category.menuItems)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.name, style: textTheme.titleMedium),
                        if (item.description.isNotEmpty)
                          Text(
                            item.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodyMedium,
                          ),
                        const SizedBox(height: 4),
                        Text(
                          item.isAvailable
                              ? formatPrice(item.price)
                              : '${formatPrice(item.price)} - Unavailable',
                          style: TextStyle(
                            color: item.isAvailable
                                ? const Color(0xFFB85600)
                                : Colors.grey.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ?itemTrailing?.call(item),
                ],
              ),
            ),
          ?footer,
        ],
      ),
    );
  }
}
