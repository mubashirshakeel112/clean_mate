class CategoryModel {
  final String? id;
  final String? name;
  final String? image;
  final int? order;

  const CategoryModel({this.id, this.name, this.image, this.order});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      order: json['order'],
    );
  }
}
