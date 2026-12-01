import 'package:edulearn_mobile/feature/course/domain/entity/delete_course_entity.dart';

class DeleteCourseModel extends DeleteCourseEntity {
  DeleteCourseModel({
    required super.success,
    required super.message,
    required super.data,
  });
  
  factory DeleteCourseModel.fromJson(Map<String, dynamic> json) {
    return DeleteCourseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'],
    );
  }
}
