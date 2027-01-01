import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/utils/validators.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';
import 'package:reestaurant_app/features/reusable_widgets/loading_button.dart';
import 'package:reestaurant_app/features/restaurant/domain/entities/restaurant_type.dart';

import 'package:reestaurant_app/features/restaurant_request/presentation/providers/restaurant_request_provider.dart';
import 'package:reestaurant_app/features/reusable_widgets/text_form_field.dart';

class RestaurantRequestFormularScreen extends ConsumerStatefulWidget {
  const RestaurantRequestFormularScreen({super.key});

  @override
  ConsumerState<RestaurantRequestFormularScreen> createState() =>
      _RestaurantRequestFormularScreenState();
}

class _RestaurantRequestFormularScreenState
    extends ConsumerState<RestaurantRequestFormularScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final addressController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();

  RestaurantType? selectedRestaurantType;

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    addressController.dispose();
    phoneNumberController.dispose();
    emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(restaurantRequestProvider.notifier)
        .createRestaurantRequestNotifier(
          nameController.text.trim(),
          descriptionController.text.trim(),
          addressController.text.trim(),
          selectedRestaurantType!,
          phoneNumberController.text.trim(),
          emailController.text.trim(),
        );
    if (!mounted) return;

    switch (ref.read(restaurantRequestProvider)) {
      case AsyncError(:final error):
        showAppSnackBar(
          context,
          friendlyError(error, 'Your application failed. Please try again.'),
          isError: true,
        );
      case AsyncData():
        ref.invalidate(dashboardProvider);
        // The logged-in user now has a pending request.
        ref.read(authProvider.notifier).checkRestaurantRequest();
        showAppSnackBar(context, 'Your application was submitted!');
        context.go(AppRoutes.profile);
      default:
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final requestAsync = ref.watch(restaurantRequestProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Become a partner')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeaderBanner(
                  icon: Icons.storefront_rounded,
                  title: 'Become a Seatly partner!',
                  subtitle: 'Bring your restaurant to Seatly and reach more customers.',
                ),

                const SizedBox(height: 28),

                // Restaurant information
                Text(
                  'Restaurant Information',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  'Tell us a little about your restaurant.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: 20),

                _buildLabel(context, 'Restaurant Name'),
                CustomTextFormField(
                  controller: nameController,
                  labelText: 'Restaurant Name',
                  hintText: 'e.g. The Italian Kitchen',
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your restaurant name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 18),

                _buildLabel(context, 'Restaurant Type'),
                DropdownButtonFormField<RestaurantType>(
                  isExpanded: true,
                  initialValue: selectedRestaurantType,
                  decoration: const InputDecoration(
                    labelText: 'Restaurant Type',
                    hintText: 'Select restaurant type',
                    prefixIcon: Icon(Icons.restaurant_menu_rounded),
                  ),
                  items: RestaurantType.values.map((type) {
                    return DropdownMenuItem<RestaurantType>(
                      value: type,
                      child: Text(
                        type == RestaurantType.FASTFOOD
                            ? 'Fast Food'
                            : 'Restaurant',
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedRestaurantType = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Please select a restaurant type';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 18),

                _buildLabel(context, 'Description'),
                CustomTextFormField(
                  controller: descriptionController,
                  labelText: 'Description',
                  hintText: 'Describe your restaurant...',
                  keyboardType: TextInputType.multiline,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a description';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 18),

                _buildLabel(context, 'Restaurant Address'),
                CustomTextFormField(
                  controller: addressController,
                  labelText: 'Address',
                  hintText: 'Enter your restaurant address',
                  keyboardType: TextInputType.streetAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your restaurant address';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 28),

                // Contact information
                Text('Contact Information', style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  'How can we get in touch with you?',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: 20),

                _buildLabel(context, 'Phone Number'),
                CustomTextFormField(
                  controller: phoneNumberController,
                  labelText: 'Phone Number',
                  hintText: 'Enter your phone number',
                  keyboardType: TextInputType.phone,
                  validator: validatePhone,
                ),

                const SizedBox(height: 18),

                _buildLabel(context, 'Email Address'),
                CustomTextFormField(
                  controller: emailController,
                  labelText: 'Email Address',
                  hintText: 'Enter your email address',
                  keyboardType: TextInputType.emailAddress,
                  validator: validateEmail,
                ),

                const SizedBox(height: 32),

                LoadingButton(
                  label: 'Submit application',
                  isLoading: requestAsync.isLoading,
                  onPressed: _submit,
                ),

                const SizedBox(height: 16),

                Center(
                  child: Text(
                    'Your application will be reviewed by the Seatly team.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}
