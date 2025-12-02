

import 'package:expenses_tracker/src/entities/entities.dart';

class Category {
  final String categoryId;
  final String name;
  final String icon;
  final String color;
  final int totalAmount;

  Category({
    required this.categoryId,
    required this.name,
    required this.icon,
    required this.color,
    required this.totalAmount,
  });

  static final empty = Category(
    categoryId: '',
    name: '',
    icon: '',
    color: '',
    totalAmount: 0,
  );

  CategoryEntity toEntity() {
    return CategoryEntity(
      categoryId: categoryId,
      name: name,
      icon: icon,
      color: color,
      totalAmount: totalAmount,
    );
  }

  static Category fromEntity(CategoryEntity entity) {
    return Category(
      categoryId: entity.categoryId,
      name: entity.name,
      icon: entity.icon,
      color: entity.color,
      totalAmount: entity.totalAmount,
    );
  }
}
