import 'package:dartz/dartz.dart';

import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/network/network_info.dart';
import 'package:reestaurant_app/features/dashboard/data/datasources/dashboard_remote_data_source.dart';

import 'package:reestaurant_app/features/dashboard/domain/entities/dashboard.dart';

import '../../domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository{
  final DashboardRemoteDataSource dashboardRemoteDataSource;
  final NetworkInfo networkInfo;

  const DashboardRepositoryImpl({
    required this.dashboardRemoteDataSource,
    required this.networkInfo
  });

  @override
  Future<Either<Failure, Dashboard>> getDashboardDetails() async{
    if(await networkInfo.isConnected){
      try{
        final response = await dashboardRemoteDataSource.getDashboard();
        return Right(response);
      }catch(e){
        return Left(ServerFailure("get Dahboard Error (Repository)"));
      }
    }else{
      return Left(NetworkFailure("Network Failure"));
    }
  }

}