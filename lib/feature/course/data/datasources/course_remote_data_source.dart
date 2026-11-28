import 'package:edulearn_mobile/core/errors/result.dart';
import 'package:edulearn_mobile/feature/course/data/model/create_course_model.dart';
import 'package:edulearn_mobile/feature/course/domain/params/create_course_params.dart';

abstract class CourseRemoteDataSource {
  Future<Result<CreateCourseModel>> createCourse({
    required CreateCourseParams params,
  });
}
