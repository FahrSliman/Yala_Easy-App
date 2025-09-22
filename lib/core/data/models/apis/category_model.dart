class CategoryModel {
  int id;
  String name;
  String description;
  String image_Path;

  CategoryModel({required this.id, required this.name, required this.description, required this.image_Path});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      image_Path: json['image_path'],
    );
  }

  toJson() {}
}