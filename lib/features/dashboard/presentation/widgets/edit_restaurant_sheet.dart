import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/validators.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/list_restaurant_provider.dart';
import 'package:reestaurant_app/features/restaurant/presentation/providers/restaurant_providers.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';
import 'package:reestaurant_app/features/reusable_widgets/loading_button.dart';
import 'package:reestaurant_app/features/reusable_widgets/text_form_field.dart';

Future<void> showEditRestaurantSheet(
  BuildContext context,
  Restaurant restaurant,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useRootNavigator: true,
  useSafeArea: true,
  backgroundColor: seatlyCream,
  showDragHandle: true,
  builder: (_) => _EditRestaurantSheet(restaurant: restaurant),
);

class _EditRestaurantSheet extends ConsumerStatefulWidget {
  final Restaurant restaurant;

  const _EditRestaurantSheet({required this.restaurant});

  @override
  ConsumerState<_EditRestaurantSheet> createState() =>
      _EditRestaurantSheetState();
}

class _EditRestaurantSheetState extends ConsumerState<_EditRestaurantSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.restaurant.name);
  late final _address = TextEditingController(text: widget.restaurant.address);
  late final _phone = TextEditingController(
    text: widget.restaurant.phoneNumber,
  );
  late final _email = TextEditingController(text: widget.restaurant.email);
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _phone.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _error = null);
    await ref
        .read(restaurantProvider.notifier)
        .updateRestaurantNotifier(
          widget.restaurant.id,
          _name.text.trim(),
          widget.restaurant.restaurantType,
          _address.text.trim(),
          _phone.text.trim(),
          _email.text.trim(),
          widget.restaurant.imageUrl,
        );
    if (!mounted) return;
    if (ref.read(restaurantProvider) case AsyncError(:final error)) {
      setState(
        () =>
            _error = friendlyError(error, 'Could not save. Please try again.'),
      );
      return;
    }
    ref.invalidate(dashboardProvider);
    ref.invalidate(getAllRestaurantProvider);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Edit restaurant',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 18),
            CustomTextFormField(
              controller: _name,
              labelText: 'Name',
              hintText: 'Restaurant name',
              validator: requiredField('Please enter a name'),
            ),
            const SizedBox(height: 14),
            CustomTextFormField(
              controller: _address,
              labelText: 'Address',
              hintText: 'Restaurant address',
              validator: requiredField('Please enter an address'),
            ),
            const SizedBox(height: 14),
            CustomTextFormField(
              controller: _phone,
              labelText: 'Phone number',
              hintText: 'Restaurant phone number',
              keyboardType: TextInputType.phone,
              validator: validatePhone,
            ),
            const SizedBox(height: 14),
            CustomTextFormField(
              controller: _email,
              labelText: 'Email',
              hintText: 'Restaurant email',
              keyboardType: TextInputType.emailAddress,
              validator: validateEmail,
            ),
            if (_error case final error?) ...[
              const SizedBox(height: 14),
              Text(error, style: TextStyle(color: Colors.red.shade700)),
            ],
            const SizedBox(height: 20),
            LoadingButton(
              label: 'Save',
              isLoading: ref.watch(restaurantProvider).isLoading,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
