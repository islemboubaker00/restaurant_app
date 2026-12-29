import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';
import '../entities/menu_category.dart';

class GetAllMenuCategory extends UseCase<List<MenuCategory>,NoParams>{
  final MenuRepository menuRepository;

  GetAllMenuCategory({required this.menuRepository});
  @override
  Future<Either<Failure, List<MenuCategory>>> call(NoParams params) async{
    return await menuRepository.getAllMenuCategory();
  }
}
