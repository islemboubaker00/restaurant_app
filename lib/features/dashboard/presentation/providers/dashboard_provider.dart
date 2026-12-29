import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/dashboard.dart';
import '../notifiers/dashboard_notifier.dart';

final dashboardProvider = AsyncNotifierProvider<DashboardNotifier, Dashboard>(
  DashboardNotifier.new,
);
