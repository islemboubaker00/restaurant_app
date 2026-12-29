import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:reestaurant_app/features/auth/presentation/screens/sign_in_screen.dart';

import '../widgets/CustomScaffold.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  // Colors
  static const Color seatlyBrown = Color(0xFF491305);
  static const Color seatlyOrange = Color(0xFFFF7900);
  static const Color seatlyCream = Color(0xFFFFF8F3);
  static const Color seatlyWhite = Color(0xFFFFFFFF);

  // Local state
  bool rememberPassword = true;

  // Form key
  final _formKey = GlobalKey<FormState>();

  // Text controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authAsync = ref.watch(authProvider);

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
                content: Text('Sign up successful!'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.push(context, MaterialPageRoute(builder: (e)=>SignInScreen()));
          }
        },
      );
    });

    return CustomScaffold(
      child: Column(
        children: [

          const Expanded(
            flex: 1,
            child: SizedBox(height: 10),
          ),

          Expanded(
            flex: 7,
            child: Container(
              padding: const EdgeInsets.fromLTRB(
                25.0, 50.0, 25.0, 20.0,
              ),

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
                        'Welcome!',
                        style: TextStyle(
                          fontSize: 30.0,
                          fontWeight: FontWeight.w900,
                          color: seatlyBrown,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Orange Line
                      Container(
                        height: 4,
                        width: 60,
                        color: seatlyOrange,
                      ),

                      const SizedBox(height: 40),

                      TextFormField(
                        controller: fullNameController,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter full Name';
                          }
                          return null;
                        },

                        decoration: InputDecoration(
                          label: const Text(
                            'Full Name',
                            style: TextStyle(
                              letterSpacing: 0.5,
                              fontWeight: FontWeight.bold,
                              color: seatlyBrown,
                            ),
                          ),

                          hintText: 'Enter full Name',

                          hintStyle: const TextStyle(
                            letterSpacing: 0.5,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),

                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              width: 40,
                              color: Colors.black,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              width: 2,
                              color: seatlyOrange,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: seatlyOrange,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        style: const TextStyle(
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.bold,
                          color: seatlyBrown,
                        ),
                      ),
                      const SizedBox(height: 25,),
                      TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Email';
                          }
                          return null;
                        },

                        decoration: InputDecoration(
                          label: const Text(
                            'Email',
                            style: TextStyle(
                              letterSpacing: 0.5,
                              fontWeight: FontWeight.bold,
                              color: seatlyBrown,
                            ),
                          ),

                          hintText: 'Enter Email',

                          hintStyle: const TextStyle(
                            letterSpacing: 0.5,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),

                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              width: 40,
                              color: Colors.black,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              width: 2,
                              color: seatlyOrange,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: seatlyOrange,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        style: const TextStyle(
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.bold,
                          color: seatlyBrown,
                        ),
                      ),
                      const SizedBox(height: 25,),
                      TextFormField(
                        controller: phoneNumberController,
                        keyboardType: TextInputType.phone,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter phone Number';
                          }
                          return null;
                        },

                        decoration: InputDecoration(
                          label: const Text(
                            'Phone Number',
                            style: TextStyle(
                              letterSpacing: 0.5,
                              fontWeight: FontWeight.bold,
                              color: seatlyBrown,
                            ),
                          ),

                          hintText: 'Enter phone Number',

                          hintStyle: const TextStyle(
                            letterSpacing: 0.5,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),

                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              width: 40,
                              color: Colors.black,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              width: 2,
                              color: seatlyOrange,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: seatlyOrange,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        style: const TextStyle(
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.bold,
                          color: seatlyBrown,
                        ),
                      ),
                      const SizedBox(height: 25),

                      // Password Field
                      TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        obscuringCharacter: '*',

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Password';
                          }
                          return null;
                        },

                        decoration: InputDecoration(
                          label: const Text(
                            'Password',
                            style: TextStyle(
                              letterSpacing: 0.5,
                              fontWeight: FontWeight.bold,
                              color: seatlyBrown,
                            ),
                          ),

                          hintText: 'Enter Password',

                          hintStyle: const TextStyle(
                            letterSpacing: 0.5,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),

                          border: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.black,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              width: 2,
                              color: seatlyOrange,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: seatlyOrange,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        style: const TextStyle(
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.bold,
                          color: seatlyBrown,
                        ),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,

                        child: ElevatedButton(

                          onPressed: authAsync.isLoading
                              ? null
                              : () {
                            if (_formKey.currentState!.validate()) {

                              ref.read(authProvider.notifier).signUp(
                                fullNameController.text,
                                emailController.text.trim(),
                                phoneNumberController.text,
                                passwordController.text,
                              );

                            }
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: seatlyBrown,
                            foregroundColor: seatlyWhite,

                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),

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
                            'Sign up',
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
                            child: Divider(
                              thickness: 1,
                              color: Colors.black,
                            ),
                          ),

                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),

                            child: Text(
                              'Sign up with',
                              style: TextStyle(
                                color: Colors.black,
                              ),
                            ),
                          ),

                          const Expanded(
                            child: Divider(
                              thickness: 1,
                              color: Colors.black,
                            ),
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
                            "Have an account?",
                            style: TextStyle(
                              color: seatlyBrown,
                            ),
                          ),

                          TextButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (e)=>SignInScreen()));
                            },

                            child: const Text(
                              'Sign in',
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
