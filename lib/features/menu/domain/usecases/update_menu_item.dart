import 'dart:ffi';

import 'package:dartz/dartz.dart';
import 'package:reestaurant_app/core/errors/failure.dart';
import 'package:reestaurant_app/core/usecases/usecase.dart';
import 'package:reestaurant_app/features/menu/domain/repositories/menu_repository.dart';

import '../entities/menu_item.dart';


class UpdateMenuItem extends UseCase<MenuItem,UpdateMenuItemParams>{
  final MenuRepository menuRepository;

  UpdateMenuItem({required this.menuRepository});
  @override
  Future<Either<Failure, MenuItem>> call(UpdateMenuItemParams params) async{
    return await menuRepository.updateMenuItem(
        params.id,
        params.name,
        params.description,
        params.price,
    );
  }
}
class UpdateMenuItemParams {
  final int id;
  final String name;
  final String description;
  final Long price;

  const UpdateMenuItemParams({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
  });
}
