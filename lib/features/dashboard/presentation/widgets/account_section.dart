import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

/// The user's name, email and phone, with a log out button.
class AccountSection extends ConsumerWidget {
  const AccountSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    if (user == null) return const SizedBox.shrink();
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: seatlyOrange.withValues(alpha: 0.15),
            child: Text(
              user.name.isEmpty
                  ? '?'
                  : user.name.characters.first.toUpperCase(),
              style: textTheme.titleLarge,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  user.email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium,
                ),
                Text(user.phone, style: textTheme.bodyMedium),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Log out',
            icon: Icon(Icons.logout_rounded, color: Colors.red.shade700),
            onPressed: () async {
              final notifier = ref.read(authProvider.notifier);
              final confirmed = await confirmAction(
                context,
                title: 'Log out?',
                message: 'You will need to sign in again to book or order.',
                confirmLabel: 'Log out',
              );
              if (confirmed) await notifier.logOut();
            },
          ),
        ],
      ),
    );
  }
}
