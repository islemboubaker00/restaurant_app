import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';

import '../entities/menu_item.dart';

class GetMenuItem extends UseCase<MenuItem,GetMenuItemParams>{
  final MenuRepository menuRepository;

  GetMenuItem({required this.menuRepository});
  @override
  Future<Either<Failure, MenuItem>> call(GetMenuItemParams params) async{
    return await menuRepository.getMenuItem(params.id);
  }
}
class GetMenuItemParams {
  final int id;
  const GetMenuItemParams({
    required this.id
  });
}
