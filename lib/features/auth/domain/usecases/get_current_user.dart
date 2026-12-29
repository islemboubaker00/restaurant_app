import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';

import '../entities/user.dart';
import '../repositories/authRepository.dart';

class GetCurrentUser implements UseCase<User, NoParams>{
  final AuthRepository authRepository;
  GetCurrentUser(this.authRepository);
  @override
  Future<Either<Failure, User>> call(NoParams params) async{
    return await authRepository
        .getCurrentUser();
  }
}