import '../../domain/entities/category_entity.dart';

class CategoryModel extends CategoryEntity {
  CategoryModel({
    required String id,
    required String title,
    required String subtitle,
    required String time,
    required String color,
    required String imageUrl,
  }) : super(
          id: id,
          title: title,
          subtitle: subtitle,
          time: time,
          color: color,
          imageUrl: imageUrl,
        );

  factory CategoryModel.fromJson(Map<String, dynamic> json, String id) {
    return CategoryModel(
      id: id,
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      time: json['time'] ?? '',
      color: json['color'] ?? '#000000',
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}
