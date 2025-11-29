import '../../../../core/config/network/network_api_service.dart';
import '../../data/model/create_profile_response_model.dart';
import '../../data/model/fetch_profile_model.dart';
import '../../data/model/login_response_model.dart';
import '../../data/model/validateOtp_response_model.dart';
import '../repositories/auth_remote_repo.dart';

class AuthCase {
  final AuthRemoteRepo authRemoteRepo;
  AuthCase(this.authRemoteRepo);

  ResultFuture<LoginResponse> loginCall(Map<String, dynamic> body) {
    return authRemoteRepo.login(body);
  }

  ResultFuture<CreateProfileResponse> registerCall(Map<String, dynamic> body) {
    return authRemoteRepo.register(body);
  }

  ResultFuture<CreateProfileResponse> updateProfileCall(Map<String, dynamic> body) {
    return authRemoteRepo.updateProfile(body);
  }

  ResultFuture<ValidateOtpResponse> validateOtpCall(Map<String, dynamic> body) {
    return authRemoteRepo.validateOtp(body);
  }

  ResultFuture<FetchProfileResponse> getUserProfileCall(
      String id, Map<String, dynamic> body) {
    return authRemoteRepo.fetchProfile(id, body);
  }

  ResultFuture<dynamic> registerFcmTokenCall(Map<String, dynamic> body) {
    return authRemoteRepo.registerFcmToken(body);
  }
}
