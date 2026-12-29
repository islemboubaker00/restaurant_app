import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/presentation/providers/menu_category_providers.dart';

class MenuCart extends ConsumerStatefulWidget {
  final MenuCategory menu;

  const MenuCart({super.key, required this.menu});

  @override
  ConsumerState<MenuCart> createState() => _MenuCartState();
}

class _MenuCartState extends ConsumerState<MenuCart> {
  static const Color seatlyBrown = Color(0xFF491305);
  static const Color seatlyOrange = Color(0xFFFF7900);
  static const Color backgroundColor = Color(0xFFFFFAF7);

  @override
  Widget build(BuildContext context) {
    final menuAsync = ref.watch(menuCategoryProvider);

    ref.listen(menuCategoryProvider, (previous, next) {
      next.whenOrNull(
        error: (error, stackTrace) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
              backgroundColor: Colors.red.shade700,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        data: (menu) {
          if (menu != null && previous?.isLoading == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Get Menu successful!'),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                duration: Duration(milliseconds: 5),
              ),
            );
          }
        },
      );
    });

    return GestureDetector(
      onTap: menuAsync.isLoading
          ? null
          : () {
              ref
                  .read(menuCategoryProvider.notifier)
                  .getMenuCategory(widget.menu.id);
            },
      child: Container(
        width: 240,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: seatlyBrown.withValues(alpha: 0.07)),
          boxShadow: [
            BoxShadow(
              color: seatlyBrown.withValues(alpha: 0.08),
              blurRadius: 14,
              spreadRadius: 1,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Menu Information
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Menu Name
                    Text(
                      widget.menu.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: seatlyBrown,
                      ),
                    ),

                    const SizedBox(height: 9),

                    // Address
                    Row(
                      children: [
                        const Icon(
                          Icons.description,
                          color: seatlyOrange,
                          size: 16,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            widget.menu.description,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Bottom Action
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'View details',
                          style: TextStyle(
                            color: seatlyBrown,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Container(
                          height: 28,
                          width: 28,
                          decoration: BoxDecoration(
                            color: seatlyOrange,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
