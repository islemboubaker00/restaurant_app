import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/reservation/domain/entities/reservation_entity.dart';
import 'package:reestaurant_app/features/reservation/presentation/providers/reservation_providers.dart';

class UserReservationScreen extends ConsumerStatefulWidget {
  final int id;

  const UserReservationScreen({super.key, required this.id});

  @override
  ConsumerState<UserReservationScreen> createState() =>
      _UserReservationScreenState();
}

class _UserReservationScreenState extends ConsumerState<UserReservationScreen> {
  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${date.day} . ${months[date.month - 1]} . ${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$hour:$minute';
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'ACCEPTED':
        return Colors.green;
      case 'CANCELLED':
        return Colors.red;
      case 'PENDING':
        return seatlyOrange;
      case 'REJECTED':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref
          .read(reservationProvider.notifier)
          .getReservationUseCaseNotifier(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final reservationAsync = ref.watch(reservationProvider);
    return reservationAsync.when(
      error: (error, stackTrace) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 40),
                const SizedBox(height: 12),
                Text('Error: $error', textAlign: TextAlign.center),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    ref.invalidate(reservationProvider);
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        );
      },
      // Loading state
      loading: () {
        return const Center(
          child: CircularProgressIndicator(color: seatlyOrange),
        );
      },
      data: (Reservation? reservation) {
        if (reservation == null) {
          return const Center(child: Text('Reservation not found'));
        }
        final status = reservation.status.name;
        return RefreshIndicator(
          onRefresh: () async {
            return await ref.refresh(reservationProvider.future);
          },
          child: Scaffold(
            backgroundColor: seatlyCream,
            body: CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 210,
                  pinned: true,
                  backgroundColor: seatlyBrown,
                  foregroundColor: Colors.white,
                  title: const Text(
                    'Reservation Details',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [seatlyBrown, Color(0xFF74270D)],
                        ),
                      ),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 80, 24, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    Icons.restaurant_rounded,
                                    color: seatlyOrange,
                                    size: 20,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'YOUR RESERVATION',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                      letterSpacing: 1.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                reservation.restaurantName ?? 'Restaurant',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Reservation #${reservation.id}',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SliverPadding(
                  padding: const EdgeInsets.all(20),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Status card
                      _buildStatusCard(status),

                      const SizedBox(height: 20),

                      // Reservation details
                      _buildSectionTitle('Reservation information'),

                      const SizedBox(height: 12),

                      _buildDetailsCard([
                        _DetailItem(
                          icon: Icons.calendar_month_rounded,
                          label: 'Date',
                          value: _formatDate(reservation.reservationDate),
                        ),
                        _DetailItem(
                          icon: Icons.access_time_rounded,
                          label: 'Time',
                          value: _formatTime(reservation.reservationDate),
                        ),
                        _DetailItem(
                          icon: Icons.people_alt_outlined,
                          label: 'Number of guests',
                          value: '${reservation.peopleCount} people',
                        ),
                        _DetailItem(
                          icon: Icons.phone_outlined,
                          label: 'Phone number',
                          value: reservation.phoneNumber,
                        ),
                      ]),

                      const SizedBox(height: 24),

                      // Customer information
                      _buildSectionTitle('Customer information'),

                      const SizedBox(height: 12),

                      _buildDetailsCard([
                        _DetailItem(
                          icon: Icons.person_outline_rounded,
                          label: 'Customer name',
                          value: reservation.userName ?? 'Not available',
                        ),
                      ]),

                      const SizedBox(height: 24),

                      // Reservation ID
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: seatlyBrown,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.confirmation_number_outlined,
                              color: seatlyOrange,
                              size: 28,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Reservation reference',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    '#${reservation.id}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusCard(String status) {
    final color = _statusColor(status);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: seatlyBrown.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              status.toUpperCase() == 'CONFIRMED'
                  ? Icons.check_circle_outline
                  : status.toUpperCase() == 'CANCELLED'
                  ? Icons.cancel_outlined
                  : Icons.hourglass_top_rounded,
              color: color,
              size: 25,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Reservation status',
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                ),
                const SizedBox(height: 5),
                Text(
                  status,
                  style: TextStyle(
                    color: color,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: seatlyBrown,
        fontSize: 19,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildDetailsCard(List<_DetailItem> items) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: seatlyBrown.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          final item = items[index];

          return Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: seatlyCream,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item.icon, color: seatlyOrange, size: 21),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.label,
                          style: const TextStyle(
                            color: Colors.black45,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.value,
                          style: const TextStyle(
                            color: seatlyBrown,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (index != items.length - 1)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Divider(height: 1, color: Color(0xFFF1EAE5)),
                ),
            ],
          );
        }),
      ),
    );
  }
}

class _DetailItem {
  final IconData icon;
  final String label;
  final String value;

  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });
}
