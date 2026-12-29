import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';

import '../../../../core/errors/failure.dart';
import '../entities/user.dart';
import '../repositories/authRepository.dart';

class SignUp implements UseCase<User, SignUpParams>{
  final AuthRepository authRepository;
  SignUp(this.authRepository);
  @override
  Future<Either<Failure, User>> call(SignUpParams params) async{
    return await authRepository
        .signup(
        params.name,
        params.email,
        params.phone,
        params.password
    );
  }
}
class SignUpParams {
  final String name;
  final String email;
  final String phone;
  final String password;
  SignUpParams({
    required this.name,
    required this.email,
    required this.phone,
    required this.password
  });
}