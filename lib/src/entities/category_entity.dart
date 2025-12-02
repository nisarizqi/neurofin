class CategoryEntity {
  final String categoryId;
  final String name;
  final String icon;
  final String color;
  final int totalAmount;

  CategoryEntity({
    required this.categoryId,
    required this.name,
    required this.icon,
    required this.color,
    required this.totalAmount,
  });

  Map<String, Object?> toDocument() {
    return {
      'categoryId': categoryId,
      'name': name,
      'icon': icon,
      'color': color,
      'totalAmount': totalAmount,
    };
  }

  static CategoryEntity fromDocument(Map<String, dynamic> doc) {
    return CategoryEntity(
      categoryId: doc['categoryId'] as String,
      name: doc['name'] as String,
      icon: doc['icon'] as String,
      color: doc['color'] as String,
      totalAmount: doc['totalAmount'] as int,
    );
  }
}
