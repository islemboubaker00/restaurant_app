import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/theme/colors.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:reestaurant_app/features/reusable_widgets/text_form_field.dart';

import '../../../../core/navigation/app_router.dart';
import '../widgets/CustomScaffold.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  // Local state
  bool rememberPassword = true;

  // Form key
  final _formKey = GlobalKey<FormState>();

  // Text controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 1. Watch authentication state
    final authAsync = ref.watch(authProvider);

    // 2. Listen for authentication changes
    ref.listen(authProvider, (previous, next) {
      next.whenOrNull(
        // Login failed
        error: (error, stackTrace) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
              backgroundColor: Colors.red,
            ),
          );
        },

        // Login successful
        data: (user) {
          if (user != null && previous?.isLoading == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Login successful!'),
                backgroundColor: Colors.green,
              ),
            );
            MaterialApp.router(routerConfig: ref.watch(appRouterProvider));
          }
        },
      );
    });

    return CustomScaffold(
      child: Column(
        children: [
          const Expanded(flex: 1, child: SizedBox(height: 10)),

          Expanded(
            flex: 7,
            child: Container(
              padding: const EdgeInsets.fromLTRB(25.0, 50.0, 25.0, 20.0),

              decoration: const BoxDecoration(
                color: seatlyCream,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),

              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Welcome Text
                      const Text(
                        'Welcome Back!',
                        style: TextStyle(
                          fontSize: 30.0,
                          fontWeight: FontWeight.w900,
                          color: seatlyBrown,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Orange Line
                      Container(height: 4, width: 60, color: seatlyOrange),

                      const SizedBox(height: 40),

                      // Email Field
                      CustomTextFormField(
                        labelText: 'Email',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      CustomTextFormField(
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        obscureText: true,
                        suffixIcon: const Icon(Icons.visibility),
                      ),

                      const SizedBox(height: 25),

                      // Remember Password / Forgot Password
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Checkbox(
                                  value: rememberPassword,

                                  onChanged: (bool? value) {
                                    setState(() {
                                      rememberPassword = value ?? false;
                                    });
                                  },

                                  activeColor: seatlyOrange,
                                  checkColor: seatlyWhite,

                                  side: const BorderSide(color: Colors.black),

                                  visualDensity: VisualDensity.compact,

                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),

                                const Flexible(
                                  child: Text(
                                    'Remember me',
                                    overflow: TextOverflow.ellipsis,

                                    style: TextStyle(
                                      letterSpacing: 0.5,
                                      fontWeight: FontWeight.bold,
                                      color: seatlyBrown,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          TextButton(
                            onPressed: () {
                              // TODO: Navigate to Forgot Password Screen
                            },

                            child: const Text(
                              'Forgot password?',
                              style: TextStyle(
                                letterSpacing: 0.5,
                                fontWeight: FontWeight.bold,
                                color: seatlyOrange,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      // Sign In Button
                      SizedBox(
                        width: double.infinity,

                        child: ElevatedButton(
                          onPressed: authAsync.isLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    ref
                                        .read(authProvider.notifier)
                                        .login(
                                          emailController.text.trim(),
                                          passwordController.text,
                                        );
                                  }
                                },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: seatlyBrown,
                            foregroundColor: seatlyWhite,

                            padding: const EdgeInsets.symmetric(vertical: 16),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          child: authAsync.isLoading
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: seatlyWhite,
                                  ),
                                )
                              : const Text(
                                  'Sign in',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Sign Up With Divider
                      Row(
                        children: [
                          const Expanded(
                            child: Divider(thickness: 1, color: Colors.black),
                          ),

                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),

                            child: Text(
                              'Sign up with',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),

                          const Expanded(
                            child: Divider(thickness: 1, color: Colors.black),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      // Sign Up
                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,

                        children: [
                          const Text(
                            "Don't have an account?",
                            style: TextStyle(color: seatlyBrown),
                          ),

                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (e) => SignUpScreen(),
                                ),
                              );
                            },

                            child: const Text(
                              'Sign up',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: seatlyOrange,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
