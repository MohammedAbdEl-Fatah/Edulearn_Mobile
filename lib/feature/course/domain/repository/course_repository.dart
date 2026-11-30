import 'package:edulearn_mobile/core/errors/result.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/course_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/course_list_item_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/params/create_course_params.dart';

abstract class CourseRepository {
  //teacher
  Future<Result<CourseEntity>> createCourse({
    required CreateCourseParams params,
  });
  Future<Result<void>> editCourse();
  //TODO:in new version add discount
  //student
  Future<Result<List<CourseListItemEntity>>> getMyCourseTeacher();
  //tODO:implement fetch data for student
  Future<Result<List<CourseListItemEntity>>> getMyCourseStudent();
}
