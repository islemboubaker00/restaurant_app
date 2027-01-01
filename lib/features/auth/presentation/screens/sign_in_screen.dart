import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/core/utils/validators.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/auth/presentation/widgets/auth_form_layout.dart';
import 'package:reestaurant_app/features/restaurant_request/presentation/providers/restaurant_request_provider.dart';
import 'package:reestaurant_app/features/reusable_widgets/app_card.dart';
import 'package:reestaurant_app/features/reusable_widgets/feedback.dart';
import 'package:reestaurant_app/features/reusable_widgets/loading_button.dart';
import 'package:reestaurant_app/features/reusable_widgets/text_form_field.dart';

/// The router leaves this page by itself once the user is logged in.
class SignInScreen extends ConsumerStatefulWidget {
  /// The page to open after logging in.
  final String? from;

  const SignInScreen({super.key, this.from});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (ref.read(authProvider).isLoading) return;
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    await ref
        .read(authProvider.notifier)
        .login(
          _emailController.text.trim(),
          _passwordController.text,
          rememberMe: _rememberMe,
        );
    if (!mounted) return;

    if (ref.read(authProvider) case AsyncError(:final error)) {
      showAppSnackBar(
        context,
        friendlyError(
          error,
          'Sign in failed. Check your email and password, then try again.',
        ),
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthFormLayout(
      title: 'Welcome back!',
      subtitle: 'Sign in to book a table and place orders.',
      formKey: _formKey,
      children: [
        if (ref.watch(requestAcceptedProvider)) ...[
          const HeaderBanner(
            icon: Icons.celebration_outlined,
            title: 'Your request is accepted!',
            subtitle: 'Sign in again to open your restaurant space.',
          ),
          const SizedBox(height: 24),
        ],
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
          controller: _passwordController,
          labelText: 'Password',
          hintText: 'Enter your password',
          obscureText: true,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _submit(),
          autofillHints: const [AutofillHints.password],
          prefixIcon: const Icon(Icons.lock_outline),
          validator: (value) => value == null || value.isEmpty
              ? 'Please enter your password'
              : null,
        ),
        const SizedBox(height: 8),
        CheckboxListTile(
          value: _rememberMe,
          onChanged: (value) => setState(() => _rememberMe = value ?? false),
          title: const Text('Remember me'),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
          activeColor: seatlyOrange,
        ),
        const SizedBox(height: 12),
        LoadingButton(
          label: 'Sign in',
          isLoading: ref.watch(authProvider).isLoading,
          onPressed: _submit,
        ),
        const SizedBox(height: 12),
        AuthSwitchLink(
          question: "Don't have an account?",
          label: 'Sign up',
          onPressed: () => context.go(
            Uri(
              path: AppRoutes.signup,
              queryParameters: widget.from == null
                  ? null
                  : {'from': widget.from},
            ).toString(),
          ),
        ),
      ],
    );
  }
}
