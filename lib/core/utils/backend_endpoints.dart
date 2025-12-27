abstract class BackendEndPoint {
  static const String url = 'http://127.0.0.1:8000';
  //auth endpoints
  static const String signIn = '/api/signin';
  static const String signUp = '/api/signup';
  static const String signOut = '/api/signout';
  static const String forgotPassword = '/api/forgotPassword';
  static const String checkCode = '/api/checkCode';
  static const String resetPassword = '/api/resetPassword';
  static const String verifyEmail = '/api/verifyEmail';
  static const String resendVerificationCode = '/api/resendVerificationCode';
  static const String getGoverments = '/api/governorates';
  static const String getDepartmentsByGovermentId =
      '/api/departmentsbygovernorates';
  static const String addComplain = "/api/complaints";
  static const String getComplains = "/api/complaints/get";
  static const String getComplainById = "/api/complaintsById/";
  static const String editComplainById = "/api/complaints/update/";

  static const String getNotifications = "notifications";

  ///
  static const String getHomeView = "/api/citizen/home";
  static const String sendFCMToken = "/api/fcm-token";
}
