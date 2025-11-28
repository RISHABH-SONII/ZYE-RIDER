// api/api_endpoints.dart
class ApiEndpoints {
  static const String baseUrl = "https://conv.zye.one";

  // Authentication
  static const String login = "$baseUrl/zyepartner/user/v1/partner/login";
  static const String register = "$baseUrl/zyepartner/user/v1/create";
  static const String validateOtp = "$baseUrl/zyepartner/user/v1/verify-otp";
  static String fetchProfile(String mobileNo) => "$baseUrl/zyepartner/user/v1/phone/$mobileNo";
  // static const String validateOtp = "$baseUrl/auth/v1/user/login/otp";
  static const registerFcmToken = '$baseUrl/ride/v1/cab/register/token';
  // Profile
  static const String updateProfile = "$baseUrl/zyepartner/user/v1/update";



  // // User Profile
  // static String getUserProfile(String phoneNumber) => "$baseUrl/consumer/profile/v1/phone/$phoneNumber";
  // // static const String updateUser = "$baseUrl/auth/v1/user/update";
  // static const String updateUserProfile = "$baseUrl/consumer/profile/v1/update";
  // static const registerFcmToken = '$baseUrl/ride/v1/cab/register/token';
  //
  //
  // // Booking
  // static const String bookings = "$baseUrl/auth/v1/bookings";
  // static const String createBooking = "$baseUrl/auth/v1/bookings/create";
  //
  // // Cab Booking
  // static const String cabBooking = "$baseUrl/ride/v1/cab/search";
  // static const String estimateFareAndGetCars = "$baseUrl/ride/v1/cab/estimate/fare";
  // static String getCabRideStatus(String rideId) => "$baseUrl/ride/v1/cab/$rideId/status";
  // static String cancelCabRide(String rideId) => "$baseUrl/ride/v1/cab/cancel?rideId=$rideId";
  //
  //
  // // Cab Booking
  // static const String autoBooking = "$baseUrl/ride/v1/auto/search";
  // static const String estimateFareAndGetAuto = "$baseUrl/ride/v1/auto/estimate/fare";
  // static String getAutoRideStatus(String rideId) => "$baseUrl/ride/v1/auto/$rideId/status";
  // static String cancelAutoRide(String rideId) => "$baseUrl/ride/v1/auto/cancel?rideId=$rideId";
}

