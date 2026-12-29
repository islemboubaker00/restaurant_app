import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';

class DeleteMenuItem extends UseCase<void,DeleteMenuItemParams>{
  final MenuRepository menuRepository;
  DeleteMenuItem({required this.menuRepository});

  @override
  Future<Either<Failure, void>> call(DeleteMenuItemParams params) async{
    return await menuRepository.deleteMenuItem(params.id);
  }
}
class DeleteMenuItemParams {
  final int id;
  const DeleteMenuItemParams({
    required this.id
  });
}
