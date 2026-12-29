import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/features/auth/domain/entities/user.dart';
import '../../../../core/errors/failure.dart';


abstract class AuthRepository{
  Future<Either<Failure, User>> signIn(
      String email,
      String password
  );
  Future<Either<Failure, User>> signup(
      String name,
      String email,
      String phone,
      String mdp
  );
  Future<Either<Failure, void>> logOut();
  Future<Either<Failure, User>> getCurrentUser();
  Future<Either<Failure, bool>> changePassword(
      String oldPassword,
      String newPassword
  );
}