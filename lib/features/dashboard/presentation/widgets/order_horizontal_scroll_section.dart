import 'package:flutter/material.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/order_summary.dart';
import 'package:reestaurant_app/features/order/presentation/widgets/order_summary_cart.dart';

class OrderHorizontalScrollSection extends StatelessWidget {
  final String title;
  final List<OrderSummary> order;
  const OrderHorizontalScrollSection({
    super.key,
    required this.title,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: seatlyBrown,
            ),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 257,
          child: order.isEmpty
              ? const Center(
                  child: Text(
                    'No order available',
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: order.length,
                  itemBuilder: (context, index) {
                    return OrderSummaryCart(orderSummary: order[index]);
                  },
                ),
        ),
      ],
    );
  }
}
