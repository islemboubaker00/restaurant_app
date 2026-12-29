import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/authRepository.dart';

class ChangePassword implements UseCase<bool, ChangePasswordParams>{
  final AuthRepository authRepository;
  ChangePassword(this.authRepository);
  @override
  Future<Either<Failure, bool>> call(ChangePasswordParams params) async{
    return await authRepository
        .changePassword(params.oldPassword, params.newPassword);
  }
}
class ChangePasswordParams{
  final String oldPassword;
  final String newPassword;
  ChangePasswordParams({required this.oldPassword, required this.newPassword});
}