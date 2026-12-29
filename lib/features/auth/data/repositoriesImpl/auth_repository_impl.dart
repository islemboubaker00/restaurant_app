import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/features/auth/domain/entities/user.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/authRepository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository{
  final AuthRemoteDataSource authRemoteDataSource;
  final NetworkInfo networkInfo;
  AuthRepositoryImpl({
    required this.authRemoteDataSource,
    required this.networkInfo
  });
  @override
  Future<Either<Failure, bool>> changePassword(String oldPassword, String newPassword) async{
    if(await networkInfo.isConnected){
      try {
        final response = await authRemoteDataSource.changePassword(oldPassword, newPassword);
        return Right(response);
      } catch (e) {
        return Left(ServerFailure("Change Password Error"));
      }
    }else{
      return Left(NetworkFailure("Internet Connection Error"));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async{
    if(await networkInfo.isConnected){
      try {
        final response = await authRemoteDataSource.getCurrentUser();
        return Right(response);
      } catch (e) {
        return Left(ServerFailure("Get Current User Error"));
      }
    }else{
      return Left(NetworkFailure("Internet Connection Error"));
    }
  }

  @override
  Future<Either<Failure, void>> logOut() async{
    // Only clears the local token, so it must also work offline.
    try {
      await authRemoteDataSource.logOut();
      return const Right(null);
    } catch (e) {
      return const Left(ServerFailure("Log Out Error"));
    }
  }

  @override
  Future<Either<Failure, User>> signIn(String email, String password) async{
    if(await networkInfo.isConnected){
      try {
        final response = await authRemoteDataSource.signIn(email, password);
        return Right(response);
      } catch (e) {
        return Left(ServerFailure("Get Current User Error"));
      }
    }else{
      return Left(NetworkFailure("Internet Connection Error"));
    }
  }

  @override
  Future<Either<Failure, User>> signup(String name, String email, String phone, String mdp) async{
    if(await networkInfo.isConnected){
      try {
        final response = await authRemoteDataSource.signup(name, email, phone, mdp);
        return Right(response);
      } catch (e) {
        return Left(ServerFailure("Get Current User Error"));
      }
    }else{
      return Left(NetworkFailure("Internet Connection Error"));
    }
  }
  
}