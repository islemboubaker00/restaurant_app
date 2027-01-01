import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/order_summary.dart';
import 'package:reestaurant_app/features/order/presentation/widgets/order_summary_cart.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';

class OrderHorizontalScrollSection extends StatelessWidget {
  final String title;
  final List<OrderSummary> order;

  /// The tab this section is shown in, see [AppRoutes.order].
  final String tab;

  const OrderHorizontalScrollSection({
    super.key,
    required this.title,
    required this.order,
    required this.tab,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SectionTitle(title),
        ),
        const SizedBox(height: 6),
        if (order.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('No orders yet.'),
          )
        else
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              children: [
                for (final summary in order)
                  Container(
                    width: 240,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: OrderSummaryCart(
                      orderSummary: summary,
                      onTap: () => context.go(
                        AppRoutes.order(tab, summary.orderId),
                        extra: summary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
