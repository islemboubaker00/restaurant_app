import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final requestAsync = ref.watch(restaurantRequestProvider);

    ref.listen(restaurantRequestProvider, (previous, next) {
      next.whenOrNull(
        error: (error, stackTrace) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
              backgroundColor: Colors.red.shade700,
            ),
          );
        },
        data: (restaurantRequest) {
          if (restaurantRequest != null && previous?.isLoading == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Your application was submitted successfully!'),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
      );
    });

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 54,
                        width: 54,
                        decoration: BoxDecoration(
                          color: colorScheme.onPrimary.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          Icons.restaurant_rounded,
                          color: colorScheme.secondary,
                          size: 30,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Become a Seatly Partner!',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: colorScheme.onPrimary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Bring your restaurant to Seatly and reach more customers. '
                        'Fill in the information below to get started.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onPrimary.withValues(alpha: 0.8),
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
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
                  value: selectedRestaurantType,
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
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your phone number';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 18),

                _buildLabel(context, 'Email Address'),
                CustomTextFormField(
                  controller: emailController,
                  labelText: 'Email Address',
                  hintText: 'Enter your email address',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }

                    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

                    if (!emailRegex.hasMatch(value.trim())) {
                      return 'Please enter a valid email address';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 32),

                // Submit button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: requestAsync.isLoading
                        ? null
                        : () {
                            if (_formKey.currentState!.validate()) {
                              ref
                                  .read(restaurantRequestProvider.notifier)
                                  .createRestaurantRequestNotifier(
                                    nameController.text.trim(),
                                    descriptionController.text.trim(),
                                    addressController.text.trim(),
                                    selectedRestaurantType!,
                                    phoneNumberController.text.trim(),
                                    emailController.text.trim(),
                                  );
                            }
                          },
                    child: requestAsync.isLoading
                        ? SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              color: colorScheme.onPrimary,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.send_rounded, size: 19),
                              SizedBox(width: 10),
                              Text('Submit Application'),
                            ],
                          ),
                  ),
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
