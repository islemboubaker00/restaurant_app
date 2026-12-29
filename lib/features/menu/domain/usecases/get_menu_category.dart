import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';
import '../entities/menu_category.dart';

class GetMenuCategory extends UseCase<MenuCategory,GetMenuCategoryParams>{
  final MenuRepository menuRepository;

  GetMenuCategory({required this.menuRepository});
  @override
  Future<Either<Failure, MenuCategory>> call(GetMenuCategoryParams params) async{
    return await menuRepository.getMenuCategory(params.id);
  }
}
class GetMenuCategoryParams {
  final int id;
  const GetMenuCategoryParams({
    required this.id
  });
}
