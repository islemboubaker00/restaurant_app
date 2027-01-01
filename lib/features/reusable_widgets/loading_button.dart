import 'package:flutter/material.dart';
import 'package:reestaurant_app/core/theme/colors.dart';

/// Full-width button that shows a spinner and ignores taps while loading.
class LoadingButton extends StatelessWidget {
  final String label;
  final bool isLoading;
  final VoidCallback? onPressed;

  const LoadingButton({
    super.key,
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => ElevatedButton(
    onPressed: isLoading ? null : onPressed,
    child: isLoading
        ? const SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: seatlyOrange,
            ),
          )
        : Text(label),
  );
}
