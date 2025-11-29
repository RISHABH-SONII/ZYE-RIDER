// api/api_endpoints.dart
class ApiEndpoints {
  static const String baseUrl = "https://conv.zye.one";

  // Authentication
  static const String login = "$baseUrl/zyepartner/user/v1/partner/login";
  static const String register = "$baseUrl/zyepartner/user/v1/create";
  static const String validateOtp = "$baseUrl/zyepartner/user/v1/verify-otp";
  static const String fetchProfile = "$baseUrl/zyepartner/user/v1/phone";
  // static const String validateOtp = "$baseUrl/auth/v1/user/login/otp";
  static const registerFcmToken = '$baseUrl/ride/v1/cab/register/token';
  static const String updateProfile = "$baseUrl/zyepartner/user/v1/update";
}
