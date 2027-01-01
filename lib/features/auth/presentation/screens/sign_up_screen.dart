import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/utils/validators.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/auth/presentation/widgets/auth_form_layout.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';
import 'package:reestaurant_app/features/reusable_widgets/loading_button.dart';
import 'package:reestaurant_app/features/reusable_widgets/text_form_field.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  /// The page to open after the user has signed up and logged in.
  final String? from;

  const SignUpScreen({super.key, this.from});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _goToLogin() => context.go(
    Uri(
      path: AppRoutes.login,
      queryParameters: widget.from == null ? null : {'from': widget.from},
    ).toString(),
  );

  Future<void> _submit() async {
    if (ref.read(authProvider).isLoading) return;
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    final created = await ref
        .read(authProvider.notifier)
        .signUp(
          _nameController.text.trim(),
          _emailController.text.trim(),
          _phoneController.text.trim(),
          _passwordController.text,
        );
    if (!mounted) return;

    if (created) {
      showAppSnackBar(context, 'Account created! You can now sign in.');
      _goToLogin();
    } else if (ref.read(authProvider) case AsyncError(:final error)) {
      showAppSnackBar(
        context,
        friendlyError(
          error,
          'Sign up failed. This email may already be in use.',
        ),
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthFormLayout(
      title: 'Welcome!',
      subtitle: 'Create your Seatly account.',
      formKey: _formKey,
      children: [
        CustomTextFormField(
          controller: _nameController,
          labelText: 'Full name',
          hintText: 'Enter your full name',
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          prefixIcon: const Icon(Icons.person_outline),
          validator: requiredField('Please enter your full name'),
        ),
        const SizedBox(height: 18),
        CustomTextFormField(
          controller: _emailController,
          labelText: 'Email',
          hintText: 'Enter your email',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          prefixIcon: const Icon(Icons.mail_outline),
          validator: validateEmail,
        ),
        const SizedBox(height: 18),
        CustomTextFormField(
          controller: _phoneController,
          labelText: 'Phone number',
          hintText: 'Enter your phone number',
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.telephoneNumber],
          prefixIcon: const Icon(Icons.phone_outlined),
          validator: validatePhone,
        ),
        const SizedBox(height: 18),
        CustomTextFormField(
          controller: _passwordController,
          labelText: 'Password',
          hintText: 'Choose a password',
          obscureText: true,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _submit(),
          autofillHints: const [AutofillHints.newPassword],
          prefixIcon: const Icon(Icons.lock_outline),
          validator: (value) => value == null || value.length < 8
              ? 'Use at least 8 characters'
              : null,
        ),
        const SizedBox(height: 24),
        LoadingButton(
          label: 'Sign up',
          isLoading: ref.watch(authProvider).isLoading,
          onPressed: _submit,
        ),
        const SizedBox(height: 12),
        AuthSwitchLink(
          question: 'Already have an account?',
          label: 'Sign in',
          onPressed: _goToLogin,
        ),
      ],
    );
  }
}
