import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/auth/domain/entities/role.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/order_summary.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_status.dart';
import 'package:reestaurant_app/features/order/presentation/providers/order_provider.dart';
import 'package:reestaurant_app/features/order/presentation/widgets/order_summary_cart.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

/// Order details.
///
/// Customers can cancel a pending order here, restaurant owners can move it to
/// its next step.
class OrderScreen extends ConsumerStatefulWidget {
  final int id;

  /// Shown while the full order is loading.
  final OrderSummary? summary;

  const OrderScreen({super.key, required this.id, this.summary});

  @override
  ConsumerState<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends ConsumerState<OrderScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  Future<void> _load() async {
    if (!mounted) return;
    await ref.read(orderProvider.notifier).getOrderById(widget.id);
  }

  /// Runs [action], then reports the result and refreshes the lists.
  Future<bool> _run(Future<void> Function() action, String success) async {
    await action();
    if (!mounted) return false;
    if (ref.read(orderProvider) case AsyncError(:final error)) {
      showAppSnackBar(
        context,
        friendlyError(error, 'This did not work. Please try again.'),
        isError: true,
      );
      return false;
    }
    ref.invalidate(dashboardProvider);
    showAppSnackBar(context, success);
    return true;
  }

  Future<void> _cancel() async {
    final confirmed = await confirmAction(
      context,
      title: 'Cancel this order?',
      message: 'The restaurant will not prepare it.',
      confirmLabel: 'Cancel order',
    );
    if (!confirmed || !mounted) return;
    final navigator = Navigator.of(context);
    final cancelled = await _run(
      () => ref.read(orderProvider.notifier).deleteOrder(widget.id),
      'Order cancelled',
    );
    if (cancelled) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(orderProvider);
    // The provider is shared: ignore a previously opened order.
    final loaded = async.value?.orderId == widget.id ? async.value : null;
    final summary = widget.summary;
    final textTheme = Theme.of(context).textTheme;

    final status = loaded?.orderStatus ?? summary?.orderStatus;
    final total = loaded?.totalPrice ?? summary?.totalPrice;
    final date = summary?.createdAt ?? loaded?.updatedAt;
    final failed = async.hasError && !async.isLoading;

    return Scaffold(
      appBar: AppBar(title: Text('Order #${widget.id}')),
      body: status == null || total == null || date == null
          ? failed
                ? _error(async.error!)
                : const LoadingView()
          : RefreshIndicator(
              color: seatlyOrange,
              onRefresh: _load,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                children: [
                  HeaderBanner(
                    icon: Icons.receipt_long_rounded,
                    title:
                        loaded?.restaurantName ??
                        summary?.restaurantName ??
                        'Restaurant',
                    subtitle: formatDate(date),
                  ),
                  const SizedBox(height: 20),
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text('Items', style: textTheme.titleLarge),
                            ),
                            StatusChip(
                              label: formatEnum(status),
                              color: orderStatusColor(status),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (loaded == null)
                          failed ? _error(async.error!) : const LoadingView()
                        else ...[
                          for (final item in loaded.orderItems)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${item.quantity} x ${item.name}',
                                      style: textTheme.bodyLarge,
                                    ),
                                  ),
                                  Text(
                                    formatPrice(item.price * item.quantity),
                                    style: textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            ),
                          if (loaded.description.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            DetailRow(
                              icon: Icons.notes_rounded,
                              label: 'Note',
                              value: loaded.description,
                            ),
                          ],
                        ],
                        const Divider(height: 28, color: Color(0xFFF0E5DE)),
                        Row(
                          children: [
                            Text('Total', style: textTheme.titleMedium),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                formatPrice(total),
                                textAlign: TextAlign.end,
                                style: textTheme.titleLarge,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  ..._actions(status, enabled: !async.isLoading),
                ],
              ),
            ),
    );
  }

  Widget _error(Object error) => ErrorView(
    error: error,
    message: 'We could not load this order. Please try again.',
    onRetry: _load,
  );

  List<Widget> _actions(OrderStatus status, {required bool enabled}) {
    final isOwner =
        ref.watch(authProvider.select((auth) => auth.value?.role)) ==
        Role.RESTAURANT;

    Widget setStatus(String label, OrderStatus next, {bool danger = false}) {
      final onPressed = enabled
          ? () => _run(
              () => ref
                  .read(orderProvider.notifier)
                  .updateOrderStatus(widget.id, next),
              'Order ${next.name.toLowerCase()}',
            )
          : null;
      return danger
          ? TextButton(
              onPressed: onPressed,
              style: TextButton.styleFrom(foregroundColor: Colors.red.shade700),
              child: Text(label),
            )
          : ElevatedButton(onPressed: onPressed, child: Text(label));
    }

    if (isOwner) {
      return switch (status) {
        OrderStatus.PENDING => [
          setStatus('Accept order', OrderStatus.ACCEPTED),
          const SizedBox(height: 8),
          setStatus('Decline order', OrderStatus.CANCELLED, danger: true),
        ],
        OrderStatus.ACCEPTED => [
          setStatus('Mark as prepared', OrderStatus.PREPARED),
        ],
        OrderStatus.PREPARED => [
          setStatus('Mark as delivered', OrderStatus.DELIVERED),
        ],
        OrderStatus.DELIVERED || OrderStatus.CANCELLED => const [],
      };
    }
    if (status != OrderStatus.PENDING) return const [];
    return [
      TextButton(
        onPressed: enabled ? _cancel : null,
        style: TextButton.styleFrom(foregroundColor: Colors.red.shade700),
        child: const Text('Cancel order'),
      ),
    ];
  }
}
