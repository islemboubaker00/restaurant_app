import 'dart:ffi';

import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';

import '../entities/menu_item.dart';

class CreateMenuItem extends UseCase<MenuItem,CreateMenuItemParams>{
  final MenuRepository menuRepository;

  CreateMenuItem({required this.menuRepository});
  @override
  Future<Either<Failure, MenuItem>> call(CreateMenuItemParams params) async{
    return await menuRepository.createMenuItem(params.name, params.description, params.price,params.menuCategoryId);
  }
}
class CreateMenuItemParams {
  final String name;
  final String description;
  final Long price;
  final int menuCategoryId;

  const CreateMenuItemParams({
    required this.name,
    required this.description,
    required this.price,
    required this.menuCategoryId
  });
}
