import 'package:edulearn_mobile/feature/course/domain/entity/course_list_item_entity.dart';

class CourseListItemModel extends CourseListItemEntity {
  CourseListItemModel({
    required super.id,
    required super.title,
    required super.price,
    required super.thumbnail,
    required super.statusCourse,
    required super.totalPrice,
    required super.countStudent,
    required super.countLesson,
  });
  factory CourseListItemModel.fromJson(Map<String, dynamic> json) {
    final mainData = json["data"];
    return CourseListItemModel(
      id: mainData['id'],
      title: mainData['title'],
      price: mainData['price'],
      thumbnail: mainData['thumbnail'],
      statusCourse: mainData['statusCourse'],
      totalPrice: mainData['totalPrice'],
      countStudent: mainData['countStudent'],
      countLesson: mainData['countLesson'],
    );
  }
}
