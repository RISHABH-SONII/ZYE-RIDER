// api/api_endpoints.dart
class ApiEndpoints {
  static const String baseUrl = "https://conv.zye.one";

  // Authentication
  static const String login = "$baseUrl/zyepartner/user/v1/partner/login";
  static const String register = "$baseUrl/zyepartner/user/v1/create";
  static const String validateOtp = "$baseUrl/zyepartner/user/v1/verify-otp";
  static const String fetchProfile = "$baseUrl/zyepartner/user/v1/phone";
  // static const String validateOtp = "$baseUrl/auth/v1/user/login/otp";
  static const registerFcmToken = '$baseUrl/zye/ride/v1/cab/register/token';
  static const String updateProfile = "$baseUrl/zyepartner/user/v1/update";

  static const String acceptRide = "$baseUrl/zye/ride/v1/cab/respond";
  static String verifyOtp(String rideId, String driverId, String otp) => "$baseUrl/zye/ride/v1/cab/verification/pin?rideId=$rideId&driverId=$driverId&otp=$otp";
  static String endRide(String rideId, String driverId) => "$baseUrl/zye/ride/v1/cab/driver/end?rideId=$rideId&driverId=$driverId";
}

// https://conv.zye.one/zye/ride/v1/cab/verification/pin?rideId=f90677ed-38c4-46c5-b803-107e36dbf11c&driverId=c649de17-2001-468c-b1cd-7fd3d3c25766&otp=5400
