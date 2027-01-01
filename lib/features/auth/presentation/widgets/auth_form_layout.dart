import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reestaurant_app/core/navigation/app_routes.dart';
import 'package:reestaurant_app/core/theme/colors.dart';

/// Background photo with a cream sheet, shared by the sign in and sign up
/// pages.
class AuthFormLayout extends StatelessWidget {
  final String title;
  final String subtitle;
  final GlobalKey<FormState> formKey;
  final List<Widget> children;

  const AuthFormLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.formKey,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: seatlyBrown,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/app_background.png', fit: BoxFit.cover),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    tooltip: 'Continue as guest',
                    onPressed: () => context.go(AppRoutes.home),
                    icon: const Icon(Icons.close, color: seatlyWhite),
                  ),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: Material(
                    clipBehavior: Clip.antiAlias,
                    color: seatlyCream,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(40),
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 36, 24, 24),
                      child: AutofillGroup(
                        child: Form(
                          key: formKey,
                          child: Column(
                            children: [
                              Text(title, style: textTheme.headlineLarge),
                              const SizedBox(height: 8),
                              Container(
                                height: 4,
                                width: 60,
                                color: seatlyOrange,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                subtitle,
                                textAlign: TextAlign.center,
                                style: textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 28),
                              ...children,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "Question? Link" line at the bottom of the auth pages.
class AuthSwitchLink extends StatelessWidget {
  final String question;
  final String label;
  final VoidCallback onPressed;

  const AuthSwitchLink({
    super.key,
    required this.question,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(question, style: const TextStyle(color: seatlyBrown)),
      TextButton(
        onPressed: onPressed,
        child: Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: seatlyOrange,
          ),
        ),
      ),
    ],
  );
}
