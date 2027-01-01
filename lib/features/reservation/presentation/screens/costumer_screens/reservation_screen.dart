import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/features/auth/domain/entities/role.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/reservation_summary.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_status.dart';
import 'package:reestaurant_app/features/reservation/presentation/providers/reservation_providers.dart';
import 'package:reestaurant_app/features/reservation/presentation/widgets/reservation_summary_cart.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';

/// Reservation details.
///
/// Customers can cancel here, restaurant owners can accept or reject.
class UserReservationScreen extends ConsumerStatefulWidget {
  final int id;

  /// Shown while the full reservation is loading.
  final ReservationSummary? summary;

  const UserReservationScreen({super.key, required this.id, this.summary});

  @override
  ConsumerState<UserReservationScreen> createState() =>
      _UserReservationScreenState();
}

class _UserReservationScreenState extends ConsumerState<UserReservationScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  Future<void> _load() async {
    if (!mounted) return;
    await ref
        .read(reservationProvider.notifier)
        .getReservationUseCaseNotifier(widget.id);
  }

  /// Runs [action], then reports the result and refreshes the lists.
  Future<bool> _run(Future<void> Function() action, String success) async {
    await action();
    if (!mounted) return false;
    if (ref.read(reservationProvider) case AsyncError(:final error)) {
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
      title: 'Cancel this reservation?',
      message: 'You will lose your table request.',
      confirmLabel: 'Cancel reservation',
    );
    if (!confirmed || !mounted) return;
    final navigator = Navigator.of(context);
    final cancelled = await _run(
      () => ref
          .read(reservationProvider.notifier)
          .deleteReservationUseCaseNotifier(widget.id),
      'Reservation cancelled',
    );
    if (cancelled) navigator.pop();
  }

  Future<void> _setStatus(ReservationStatus status) => _run(
    () => ref
        .read(reservationProvider.notifier)
        .updateReservationStatusNotifier(widget.id, status),
    'Reservation ${status.name.toLowerCase()}',
  );

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(reservationProvider);
    // The provider is shared: ignore a previously opened reservation.
    final loaded = async.value?.id == widget.id ? async.value : null;
    final summary = widget.summary;

    final status = loaded?.status ?? summary?.reservationStatus;
    final date = loaded?.reservationDate ?? summary?.date;
    final guests = loaded?.peopleCount ?? summary?.peopleCount;

    return Scaffold(
      appBar: AppBar(title: Text('Reservation #${widget.id}')),
      body: status == null || date == null || guests == null
          ? async.hasError && !async.isLoading
                ? ErrorView(
                    error: async.error!,
                    message:
                        'We could not load this reservation. Please try again.',
                    onRetry: _load,
                  )
                : const LoadingView()
          : RefreshIndicator(
              color: seatlyOrange,
              onRefresh: _load,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                children: [
                  HeaderBanner(
                    icon: Icons.event_available_rounded,
                    title:
                        loaded?.restaurantName ??
                        summary?.restaurantName ??
                        'Restaurant',
                    subtitle: '${formatDate(date)} at ${formatTime(date)}',
                  ),
                  const SizedBox(height: 20),
                  AppCard(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Details',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ),
                            StatusChip(
                              label: formatEnum(status),
                              color: reservationStatusColor(status),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        DetailRow(
                          icon: Icons.people_outline,
                          label: 'Guests',
                          value: formatGuests(guests),
                        ),
                        if (loaded != null)
                          DetailRow(
                            icon: Icons.phone_outlined,
                            label: 'Phone number',
                            value: loaded.phoneNumber,
                          ),
                        if (loaded?.userName case final name?)
                          DetailRow(
                            icon: Icons.person_outline,
                            label: 'Booked by',
                            value: name,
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

  List<Widget> _actions(ReservationStatus status, {required bool enabled}) {
    final isOwner =
        ref.watch(authProvider.select((auth) => auth.value?.role)) ==
        Role.RESTAURANT;
    final isPending = status == ReservationStatus.PENDING;

    if (isOwner) {
      if (!isPending) return const [];
      return [
        ElevatedButton(
          onPressed: enabled
              ? () => _setStatus(ReservationStatus.ACCEPTED)
              : null,
          child: const Text('Accept'),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: enabled
              ? () => _setStatus(ReservationStatus.REJECTED)
              : null,
          style: TextButton.styleFrom(foregroundColor: Colors.red.shade700),
          child: const Text('Reject'),
        ),
      ];
    }
    if (!isPending && status != ReservationStatus.ACCEPTED) return const [];
    return [
      TextButton(
        onPressed: enabled ? _cancel : null,
        style: TextButton.styleFrom(foregroundColor: Colors.red.shade700),
        child: const Text('Cancel reservation'),
      ),
    ];
  }
}
