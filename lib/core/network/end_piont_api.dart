class AuthEndPiontApi {
  AuthEndPiontApi._();
  static const String login = '/auth/login';
  static const String signUpStudent = '/auth/sign-up/student';
  static const String signUpTeacher = '/auth/sign-up/teacher';
  static const String confirmEmail = '/auth/confirm-email';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh-token';
  static const String resendOtp = '/auth/generated-otp';
  static const String forgotPassword = '/auth/forget-password';
}

class UserEndPoint {
  UserEndPoint._();
  static const String profileUser = "/user/profile";
  static const String editProfile = "/user/edit-profile";
}

class CourseEndPoint {
  CourseEndPoint._();
  static const String createCourse = "/course/create";
}
