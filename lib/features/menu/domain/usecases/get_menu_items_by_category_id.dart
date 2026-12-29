import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';

import '../entities/menu_item.dart';

class GetMenuItemsByCategoryId extends UseCase<List<MenuItem>,GetMenuItemsByCategoryIdParams>{
  final MenuRepository menuRepository;

  GetMenuItemsByCategoryId({required this.menuRepository});
  @override
  Future<Either<Failure,List<MenuItem>>> call(GetMenuItemsByCategoryIdParams params) async{
    return await menuRepository.getMenuItemsByCategoryId(params.id);
  }
}
class GetMenuItemsByCategoryIdParams {
  final int id;

  const GetMenuItemsByCategoryIdParams({
    required this.id
  });
}