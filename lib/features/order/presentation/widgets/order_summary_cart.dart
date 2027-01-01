import 'package:flutter/material.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/order_summary.dart';
import 'package:reestaurant_app/features/order/domain/entities/order_status.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';

Color orderStatusColor(OrderStatus status) => switch (status) {
  OrderStatus.PENDING => Colors.orange.shade800,
  OrderStatus.ACCEPTED => Colors.blue.shade700,
  OrderStatus.PREPARED => Colors.purple.shade600,
  OrderStatus.DELIVERED => Colors.green.shade700,
  OrderStatus.CANCELLED => Colors.grey.shade700,
};

class OrderSummaryCart extends StatelessWidget {
  final OrderSummary orderSummary;
  final VoidCallback? onTap;

  const OrderSummaryCart({super.key, required this.orderSummary, this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    Widget line(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(icon, color: seatlyOrange, size: 17),
          const SizedBox(width: 6),
          Expanded(child: Text(text, style: textTheme.bodyMedium)),
        ],
      ),
    );

    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Order #${orderSummary.orderId}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium,
                ),
              ),
              StatusChip(
                label: formatEnum(orderSummary.orderStatus),
                color: orderStatusColor(orderSummary.orderStatus),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            orderSummary.restaurantName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          line(
            Icons.payments_outlined,
            formatPrice(orderSummary.totalPrice),
          ),
          line(
            Icons.calendar_today_outlined,
            formatDate(orderSummary.createdAt),
          ),
        ],
      ),
    );
  }
}
