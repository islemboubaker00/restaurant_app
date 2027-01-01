import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_item.dart';
import 'package:reestaurant_app/features/menu/presentation/providers/menu_category_providers.dart';
import 'package:reestaurant_app/features/menu/presentation/providers/menu_item_providers.dart';
import 'package:reestaurant_app/features/menu/presentation/widgets/menu_category_tile.dart';
import 'package:reestaurant_app/features/menu/presentation/widgets/menu_form_sheet.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

/// Lets a restaurant owner manage categories and items.
class CreateMenuScreen extends ConsumerWidget {
  const CreateMenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final restaurantId = ref.watch(authProvider).value?.restaurant?.id;
    if (restaurantId == null) {
      return const StateMessage(
        icon: Icons.storefront_outlined,
        title: 'No restaurant yet',
        message: 'Your account is not linked to a restaurant.',
      );
    }

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editCategory(context, ref),
        backgroundColor: seatlyOrange,
        foregroundColor: seatlyBrown,
        icon: const Icon(Icons.add),
        label: const Text('Category'),
      ),
      body: ref
          .watch(listMenuCategoryProvider(restaurantId))
          .when(
            loading: () => const LoadingView(),
            error: (error, _) => ErrorView(
              error: error,
              message: 'We could not load your menu. Please try again.',
              onRetry: () => ref.invalidate(listMenuCategoryProvider(restaurantId)),
            ),
            data: (categories) => categories.isEmpty
                ? const StateMessage(
                    icon: Icons.menu_book_outlined,
                    title: 'Your menu is empty',
                    message:
                        'Add a first category, such as "Starters" or "Pizzas".',
                  )
                : RefreshIndicator(
                    color: seatlyOrange,
                    onRefresh: () =>
                        ref.refresh(listMenuCategoryProvider(restaurantId).future),
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                      itemCount: categories.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (_, index) =>
                          _categoryTile(context, ref, categories[index]),
                    ),
                  ),
          ),
    );
  }

  Widget _categoryTile(
    BuildContext context,
    WidgetRef ref,
    MenuCategory category,
  ) => MenuCategoryTile(
    category: category,
    itemTrailing: (item) => _EditMenu(
      onEdit: () => _editItem(context, ref, category, item),
      onDelete: () => _delete(
        context,
        ref,
        item.name,
        () => ref.read(menuItemProvider.notifier).deleteMenuItem(item.id),
        () => ref.read(menuItemProvider),
      ),
    ),
    footer: OverflowBar(
      alignment: MainAxisAlignment.end,
      children: [
        TextButton.icon(
          onPressed: () => _editItem(context, ref, category),
          icon: const Icon(Icons.add),
          label: const Text('Add item'),
        ),
        _EditMenu(
          onEdit: () => _editCategory(context, ref, category),
          onDelete: () => _delete(
            context,
            ref,
            category.name,
            () => ref
                .read(menuCategoryProvider.notifier)
                .deleteMenuCategory(category.id),
            () => ref.read(menuCategoryProvider),
          ),
        ),
      ],
    ),
  );

  Future<void> _editCategory(
    BuildContext context,
    WidgetRef ref, [
    MenuCategory? category,
  ]) => showMenuFormSheet(
    context,
    title: category == null ? 'New category' : 'Edit category',
    name: category?.name,
    description: category?.description,
    onSave: (name, description, _) async {
      final notifier = ref.read(menuCategoryProvider.notifier);
      await (category == null
          ? notifier.createMenuCategory(name, description)
          : notifier.updateMenuCategory(category.id, name, description));
      return _finish(ref, ref.read(menuCategoryProvider));
    },
  );

  Future<void> _editItem(
    BuildContext context,
    WidgetRef ref,
    MenuCategory category, [
    MenuItem? item,
  ]) => showMenuFormSheet(
    context,
    title: item == null ? 'New item in ${category.name}' : 'Edit item',
    name: item?.name,
    description: item?.description,
    price: item?.price,
    withPrice: true,
    onSave: (name, description, price) async {
      final notifier = ref.read(menuItemProvider.notifier);
      await (item == null
          ? notifier.createMenuItem(name, description, price!, category.id)
          : notifier.updateMenuItem(item.id, name, description, price!));
      return _finish(ref, ref.read(menuItemProvider));
    },
  );

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    String name,
    Future<void> Function() delete,
    AsyncValue<Object?> Function() result,
  ) async {
    final confirmed = await confirmAction(
      context,
      title: 'Delete "$name"?',
      message: 'This cannot be undone.',
      confirmLabel: 'Delete',
    );
    if (!confirmed) return;
    await delete();
    if (!context.mounted) return;
    final error = _finish(ref, result());
    showAppSnackBar(
      context,
      error == null
          ? '"$name" was deleted'
          : friendlyError(error, 'Could not delete "$name".'),
      isError: error != null,
    );
  }

  /// Returns the error of [result], or reloads the menu if there is none.
  Object? _finish(WidgetRef ref, AsyncValue<Object?> result) {
    if (result.hasError) return result.error;
    // Without an id, this reloads the menu of every restaurant.
    ref.invalidate(listMenuCategoryProvider);
    return null;
  }
}

class _EditMenu extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _EditMenu({required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        tooltip: 'Edit',
        onPressed: onEdit,
        icon: const Icon(Icons.edit_outlined, color: seatlyBrown, size: 20),
      ),
      IconButton(
        tooltip: 'Delete',
        onPressed: onDelete,
        icon: Icon(Icons.delete_outline, color: Colors.red.shade700, size: 20),
      ),
    ],
  );
}
