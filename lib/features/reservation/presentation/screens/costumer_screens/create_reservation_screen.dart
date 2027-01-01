import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/formatters.dart';
import 'package:reestaurant_app/core/utils/validators.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:reestaurant_app/features/reservation/presentation/providers/reservation_providers.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/restaurant_by_id_provider.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';
import 'package:reestaurant_app/features/reusable_widgets/loading_button.dart';
import 'package:reestaurant_app/features/reusable_widgets/text_form_field.dart';

class CreateReservationScreen extends ConsumerStatefulWidget {
  final int restaurantId;

  const CreateReservationScreen({super.key, required this.restaurantId});

  @override
  ConsumerState<CreateReservationScreen> createState() =>
      _CreateReservationScreenState();
}

class _CreateReservationScreenState
    extends ConsumerState<CreateReservationScreen> {
  static const _maxGuests = 20;

  final _formKey = GlobalKey<FormState>();
  late final _phoneController = TextEditingController(
    text: ref.read(authProvider).value?.phone,
  );
  DateTime? _date;
  TimeOfDay? _time;
  int _guests = 2;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (date != null && mounted) setState(() => _date = date);
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _time ?? const TimeOfDay(hour: 20, minute: 0),
    );
    if (time != null && mounted) setState(() => _time = time);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final date = _date;
    final time = _time;
    if (date == null || time == null) {
      showAppSnackBar(context, 'Please choose a date and time', isError: true);
      return;
    }
    final reservationDate = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    if (reservationDate.isBefore(DateTime.now())) {
      showAppSnackBar(
        context,
        'Please choose a time in the future',
        isError: true,
      );
      return;
    }

    await ref
        .read(reservationProvider.notifier)
        .createReservationUseCaseNotifier(
          widget.restaurantId,
          _phoneController.text.trim(),
          reservationDate,
          _guests,
        );
    if (!mounted) return;

    switch (ref.read(reservationProvider)) {
      case AsyncError(:final error):
        showAppSnackBar(
          context,
          friendlyError(error, 'Your booking failed. Please try again.'),
          isError: true,
        );
      case AsyncData():
        ref.invalidate(dashboardProvider);
        showAppSnackBar(context, 'Your table request was sent!');
        context.go(AppRoutes.profile);
      default:
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final restaurant = ref
        .watch(restaurantByIdProvider(widget.restaurantId))
        .value;
    final date = _date;

    return Scaffold(
      appBar: AppBar(title: const Text('Book a table')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderBanner(
                  icon: Icons.event_available_rounded,
                  title: restaurant?.name ?? 'Your reservation',
                  subtitle: restaurant?.address ?? 'Choose when to visit.',
                ),
                const SizedBox(height: 24),
                Text('When?', style: textTheme.titleLarge),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _PickerCard(
                        icon: Icons.calendar_month_outlined,
                        label: 'Date',
                        value: date == null ? 'Choose' : formatDate(date),
                        onTap: _pickDate,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _PickerCard(
                        icon: Icons.access_time_rounded,
                        label: 'Time',
                        value: _time?.format(context) ?? 'Choose',
                        onTap: _pickTime,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text('How many people?', style: textTheme.titleLarge),
                const SizedBox(height: 12),
                AppCard(
                  child: Row(
                    children: [
                      const Icon(Icons.people_outline, color: seatlyOrange),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          formatGuests(_guests),
                          style: textTheme.titleMedium,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Fewer guests',
                        onPressed: _guests > 1
                            ? () => setState(() => _guests--)
                            : null,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      IconButton(
                        tooltip: 'More guests',
                        onPressed: _guests < _maxGuests
                            ? () => setState(() => _guests++)
                            : null,
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text('How can we reach you?', style: textTheme.titleLarge),
                const SizedBox(height: 12),
                CustomTextFormField(
                  controller: _phoneController,
                  labelText: 'Phone number',
                  hintText: 'Enter your phone number',
                  keyboardType: TextInputType.phone,
                  prefixIcon: const Icon(Icons.phone_outlined),
                  validator: validatePhone,
                ),
                const SizedBox(height: 28),
                LoadingButton(
                  label: 'Request a table',
                  isLoading: ref.watch(reservationProvider).isLoading,
                  onPressed: _submit,
                ),
                const SizedBox(height: 12),
                Center(
                  child: Text(
                    'The restaurant will confirm your request.',
                    style: textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PickerCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _PickerCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    onTap: onTap,
    child: DetailRow(icon: icon, label: label, value: value),
  );
}
