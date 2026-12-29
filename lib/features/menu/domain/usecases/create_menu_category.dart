import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';

class CreateMenuCategory extends UseCase<MenuCategory,CreateMenuCategoryParams>{
  final MenuRepository menuRepository;

  CreateMenuCategory({required this.menuRepository});
  @override
  Future<Either<Failure, MenuCategory>> call(CreateMenuCategoryParams params) async{
    return await menuRepository.createMenuCategory(params.name, params.description);
  }
}
class CreateMenuCategoryParams {
  final String name;
  final String description;

  const CreateMenuCategoryParams({
    required this.name,
    required this.description
  });
}