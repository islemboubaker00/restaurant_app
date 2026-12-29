import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';

import '../entities/user.dart';
import '../repositories/authRepository.dart';

class SignIn extends UseCase<User, SignInParams>{
  final AuthRepository authRepository;
  SignIn(this.authRepository);
  @override
  Future<Either<Failure, User>> call(SignInParams params) async{
    return await authRepository
        .signIn(params.email, params.password);
  }
}
class SignInParams {
  final String email;
  final String password;
  SignInParams({
    required this.email,
    required this.password
  });
}