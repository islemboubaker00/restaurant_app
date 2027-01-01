import 'package:reestaurant_app/core/utils/json_parsing.dart';
import 'package:reestaurant_app/features/menu/data/models/menu_item_model.dart';
import 'package:reestaurant_app/features/menu/domain/entities/menu_category.dart';

class MenuCategoryModel extends MenuCategory{
  const MenuCategoryModel({
    required super.id,
    required super.name,
    required super.description,
    required super.menuItems
  });
  factory MenuCategoryModel.fromJson(Map<String,dynamic> json){
    return MenuCategoryModel(
        id: json['id'],
        name: json['name'],
        description: json['description'] ?? '',
        menuItems: parseList(json['menuItems'], MenuItemModel.fromJson)
    );
  }
  Map<String,dynamic> toJson(){
    return{
        'id':id,
        'name':name,
        'description':description,
        'menuItems':menuItems
    };
  }


}