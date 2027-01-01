import 'package:flutter/material.dart';
import 'package:reestaurant_app/core/theme/colors.dart';

/// Restaurant photo, with a placeholder when it is missing or fails to load.
class RestaurantImage extends StatelessWidget {
  final String? imageUrl;
  final double iconSize;

  const RestaurantImage({
    super.key,
    required this.imageUrl,
    this.iconSize = 42,
  });

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;
    if (url == null || url.isEmpty) return _placeholder();
    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, _, _) => _placeholder(),
      loadingBuilder: (_, child, progress) =>
          progress == null ? child : _placeholder(),
    );
  }

  Widget _placeholder() => Container(
    color: const Color(0xFFFFE9D6),
    alignment: Alignment.center,
    child: Icon(Icons.restaurant, size: iconSize, color: seatlyBrown),
  );
}
