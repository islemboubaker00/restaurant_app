import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/authRepository.dart';

class LogOut implements UseCase<void, NoParams>{
  final AuthRepository authRepository;
  LogOut(this.authRepository);
  @override
  Future<Either<Failure, void>> call(NoParams params) async{
    return await authRepository
        .logOut();
  }
}