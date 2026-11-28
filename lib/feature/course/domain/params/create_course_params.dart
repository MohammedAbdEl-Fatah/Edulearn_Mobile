import 'dart:io';

class CreateCourseParams {
  final String title;
  final String description;
  final num price;
  final num discount;
  final String category;
  final File thumbnail;

  CreateCourseParams({
    required this.title,
    required this.description,
    required this.price,
    required this.discount,
    required this.category,
    required this.thumbnail,
  });
}
