import 'package:flutter/material.dart';
import 'package:reestaurant_app/features/dashboard/presentation/widgets/account_section.dart';

class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [AccountSection()],
    );
  }
}
