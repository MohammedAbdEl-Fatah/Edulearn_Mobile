class DeleteCourseEntity {
  final bool success;
  final String message;
  final DataDeleteCourseEntity data;

  DeleteCourseEntity({
    required this.success,
    required this.message,
    required this.data,
  });
}

class DataDeleteCourseEntity {
  final bool acknowledged;
  final int deletedCount;

  DataDeleteCourseEntity({
    required this.acknowledged,
    required this.deletedCount,
  });
}
