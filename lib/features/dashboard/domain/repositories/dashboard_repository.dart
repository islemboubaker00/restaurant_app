import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/features/dashboard/domain/entities/dashboard.dart';

abstract class DashboardRepository {
  Future<Either<Failure,Dashboard>> getDashboardDetails();
}