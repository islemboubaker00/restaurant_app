import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';

import '../entities/menu_category.dart';

class UpdateMenuCategory extends UseCase<MenuCategory,UpdateMenuCategoryParams>{
  final MenuRepository menuRepository;

  UpdateMenuCategory({required this.menuRepository});
  @override
  Future<Either<Failure, MenuCategory>> call(UpdateMenuCategoryParams params) async{
    return await menuRepository.updateMenuCategory(params.id, params.name, params.description);
  }
}
class UpdateMenuCategoryParams {
  final int id;
  final String name;
  final String description;

  const UpdateMenuCategoryParams({
    required this.id,
    required this.name,
    required this.description
  });
}
