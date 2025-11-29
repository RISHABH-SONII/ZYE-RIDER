import '../../../../core/config/network/network_api_service.dart';
import '../../data/model/create_profile_response_model.dart';
import '../../data/model/fetch_profile_model.dart';
import '../../data/model/login_response_model.dart';
import '../../data/model/validateOtp_response_model.dart';

abstract class AuthRemoteRepo {
  ResultFuture<LoginResponse> login(Map<String, dynamic> body);
  ResultFuture<CreateProfileResponse> register(Map<String, dynamic> body);
  ResultFuture<ValidateOtpResponse> validateOtp(Map<String, dynamic> body);
  ResultFuture<FetchProfileResponse> fetchProfile(
      String mobileNum, Map<String, dynamic> body);
  ResultFuture<dynamic> registerFcmToken(Map<String, dynamic> body);
  ResultFuture<CreateProfileResponse> updateProfile(Map<String, dynamic> body);
}
