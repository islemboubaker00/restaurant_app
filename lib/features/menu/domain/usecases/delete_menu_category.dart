import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';

class DeleteMenuCategory extends UseCase<void,DeleteMenuCategoryParams>{
  final MenuRepository menuRepository;
  DeleteMenuCategory({required this.menuRepository});

  @override
  Future<Either<Failure, void>> call(DeleteMenuCategoryParams params) async{
    return await menuRepository.deleteMenuCategory(params.id);
  }
}
class DeleteMenuCategoryParams {
  final int id;
  const DeleteMenuCategoryParams({
    required this.id
  });
}
