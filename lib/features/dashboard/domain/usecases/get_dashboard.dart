import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/dashboard.dart';
import 'package:reestaurant_app/features/dashboard/domain/repositories/dashboard_repository.dart';

class GetDashboard extends UseCase<Dashboard, NoParams>{
  final DashboardRepository dashboardRepository;

  GetDashboard({required this.dashboardRepository});

  @override
  Future<Either<Failure, Dashboard>> call(NoParams params) async{
    return await dashboardRepository.getDashboardDetails();
  }

}