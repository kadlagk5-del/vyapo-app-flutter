class CategoryModel {
  final String id;
  final String name;

  CategoryModel({required this.id, required this.name});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: (json['id'] ?? json['categoryId'] ?? json['uuid'] ?? '').toString(),
      name: (json['name'] ?? json['categoryName'] ?? '').toString(),
    );
  }
}


