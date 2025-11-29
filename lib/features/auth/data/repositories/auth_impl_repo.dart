import 'package:fpdart/fpdart.dart';

import '../../../../core/config/app_exception.dart';
import '../../../../core/config/network/base_api_service.dart';
import '../../../../core/config/network/network_api_service.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../domain/repositories/auth_remote_repo.dart';
import '../model/create_profile_response_model.dart';
import '../model/fetch_profile_model.dart';
import '../model/login_response_model.dart';
import '../model/validateOtp_response_model.dart';

class AuthRemoteImpl implements AuthRemoteRepo {
  static final BaseApiServices _apiServices = NetworkApiService();

  @override
  ResultFuture<LoginResponse> login(Map<String, dynamic> body) async {
    try {
      final res = await _apiServices.getPostApiResponse(ApiEndpoints.login, body);
      return res.fold(
        (error) => Left(error),
        (data) => Right(LoginResponse.fromJson(data)),
      );
    } on AppException catch (e) {
      return Left(e);
    }
  }

  @override
  ResultFuture<ValidateOtpResponse> validateOtp(Map<String, dynamic> body) async {
    try {
      final res = await _apiServices.getPostApiResponse(ApiEndpoints.validateOtp, body);
      return res.fold(
        (error) => Left(error),
        (data) => Right(ValidateOtpResponse.fromJson(data)),
      );
    } on AppException catch (e) {
      return Left(e);
    }
  }

  @override
  ResultFuture<FetchProfileResponse> fetchProfile(
      String mobileNum, Map<String, dynamic> body) async {
    try {
      final res = await _apiServices.getGetApiResponse(
          "${ApiEndpoints.fetchProfile}/$mobileNum", body);
      print("getProfile : $res");

      return res.fold(
        (error) => Left(error),
        (data) => Right(FetchProfileResponse.fromJson(data)),
      );
    } on AppException catch (e) {
      return Left(e);
    }
  }

  @override
  ResultFuture<dynamic> registerFcmToken(Map<String, dynamic> body) async {
    try {
      final res =
          await _apiServices.getPostApiResponse(ApiEndpoints.registerFcmToken, body);
      print("Body : $body");
      return res.fold(
        (error) => Left(error),
        (data) => Right(/*StringResponseModel.fromRaw(data)*/ data),
      );
    } on AppException catch (e) {
      return Left(e);
    }
  }

  @override
  ResultFuture<CreateProfileResponse> updateProfile(Map<String, dynamic> body) async {
    try {
      final res =
          await _apiServices.getPostApiResponse(ApiEndpoints.registerFcmToken, body);
      print("Body : $body");
      return res.fold(
        (error) => Left(error),
        (data) => Right(CreateProfileResponse.fromJson(data)),
      );
    } on AppException catch (e) {
      return Left(e);
    }
  }

  @override
  ResultFuture<CreateProfileResponse> register(Map<String, dynamic> body) async {
    try {
      final res =
          await _apiServices.getPostApiResponse(ApiEndpoints.registerFcmToken, body);
      print("Body : $body");
      return res.fold(
        (error) => Left(error),
        (data) => Right(CreateProfileResponse.fromJson(data)),
      );
    } on AppException catch (e) {
      return Left(e);
    }
  }
}
