import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reestaurant_app/core/core_providers.dart';
import 'package:reestaurant_app/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:reestaurant_app/features/dashboard/data/repositoriesImpl/dashboard_repository_impl.dart';
import 'package:reestaurant_app/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:reestaurant_app/features/dashboard/domain/usecases/get_dashboard.dart';

final dashboardRemoteDataSourceProvider =
Provider<DashboardRemoteDataSource>((ref) {
  return DashboardRemoteDataSourceImpl(
    secureStorage: ref.watch(secureStorageProvider),
  );
});

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepositoryImpl(
    dashboardRemoteDataSource: ref.watch(dashboardRemoteDataSourceProvider),
    networkInfo: ref.watch(networkInfoProvider),
  );
});

final getDashboardUseCaseProvider = Provider<GetDashboard>((ref) {
  return GetDashboard(
    dashboardRepository: ref.watch(dashboardRepositoryProvider),
  );
});