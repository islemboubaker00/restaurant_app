import 'package:equatable/equatable.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_item.dart';

class MenuCategory extends Equatable{
  final int id;
  final String name;
  final String description;
  final List<MenuItem> menuItems;

  const MenuCategory({
    required this.id,
    required this.name,
    required this.description,
    required this.menuItems
  });

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    menuItems
  ];
}