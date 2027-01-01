import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request.dart';
import 'package:reestaurant_app/features/restaurant_request/domain/entities/restaurant_request_status.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/providers/restaurant_request_provider.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

/// The admin accepts or rejects the pending requests here.
class RestaurantRequestsScreen extends ConsumerStatefulWidget {
  const RestaurantRequestsScreen({super.key});

  @override
  ConsumerState<RestaurantRequestsScreen> createState() =>
      _RestaurantRequestsScreenState();
}

class _RestaurantRequestsScreenState
    extends ConsumerState<RestaurantRequestsScreen> {
  /// Disables the buttons while the server is working.
  bool _isSaving = false;

  Future<void> _accept(RestaurantRequest request) async {
    final confirmed = await confirmAction(
      context,
      title: 'Accept ${request.name}?',
      message: 'The user becomes a restaurant owner.',
      confirmLabel: 'Accept request',
    );
    if (confirmed) {
      await _setStatus(request, RestaurantRequestStatus.APPROVED);
    }
  }

  Future<void> _reject(RestaurantRequest request) async {
    final confirmed = await confirmAction(
      context,
      title: 'Reject ${request.name}?',
      message: 'The user can apply again later.',
      confirmLabel: 'Reject request',
    );
    if (confirmed) {
      await _setStatus(request, RestaurantRequestStatus.REJECTED);
    }
  }

  Future<void> _setStatus(
    RestaurantRequest request,
    RestaurantRequestStatus status,
  ) async {
    if (!mounted) return;
    setState(() => _isSaving = true);
    final worked = await ref
        .read(listRestaurantRequestProvider.notifier)
        .updateStatus(request.id, status);
    if (!mounted) return;
    setState(() => _isSaving = false);

    if (worked) {
      showAppSnackBar(context, '${request.name}: ${formatEnum(status)}');
    } else {
      showAppSnackBar(
        context,
        'This did not work. The request may already be answered, or another '
        'restaurant uses this email.',
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ref
        .watch(listRestaurantRequestProvider)
        .when(
          loading: () => const LoadingView(),
          error: (error, _) => ErrorView(
            error: error,
            message: 'We could not load the requests. Please try again.',
            onRetry: () => ref.invalidate(listRestaurantRequestProvider),
          ),
          data: (requests) => RefreshIndicator(
            color: seatlyOrange,
            onRefresh: () => ref.refresh(listRestaurantRequestProvider.future),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: [
                if (requests.isEmpty)
                  const StateMessage(
                    icon: Icons.inbox_outlined,
                    title: 'No pending requests',
                    message: 'Pull down to check again.',
                  ),
                for (final request in requests)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _RequestCard(
                      request: request,
                      onAccept: _isSaving ? null : () => _accept(request),
                      onReject: _isSaving ? null : () => _reject(request),
                    ),
                  ),
              ],
            ),
          ),
        );
  }
}

class _RequestCard extends StatelessWidget {
  final RestaurantRequest request;
  final VoidCallback? onAccept;
  final VoidCallback? onReject;

  const _RequestCard({
    required this.request,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(request.name, style: textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(request.description, style: textTheme.bodyMedium),
          const SizedBox(height: 8),
          DetailRow(
            icon: Icons.restaurant_menu_rounded,
            label: 'Type',
            value: formatRestaurantType(request.restaurantType),
          ),
          DetailRow(
            icon: Icons.location_on_outlined,
            label: 'Address',
            value: request.address,
          ),
          DetailRow(
            icon: Icons.phone_outlined,
            label: 'Phone number',
            value: request.phoneNumber,
          ),
          DetailRow(
            icon: Icons.mail_outline,
            label: 'Email',
            value: request.email,
          ),
          DetailRow(
            icon: Icons.calendar_today_outlined,
            label: 'Sent on',
            value: formatDate(request.createdAt),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onAccept,
              child: const Text('Accept'),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: onReject,
              style: TextButton.styleFrom(foregroundColor: Colors.red.shade700),
              child: const Text('Reject'),
            ),
          ),
        ],
      ),
    );
  }
}
