import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/features/auth/presentation/service/authRepo.dart';

import '../../../../core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<SendLoginOtp>(_sendOtp);
    on<VerifyOtp>(_verifyOtp);
    on<RegisterUser>(_registerUser);
    on<AuthReset>((event, emit) => emit(AuthInitial()));
  }

  Future<void> _sendOtp(SendLoginOtp event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.login),
        headers: {
          "Accept-Language": "en-IN",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "phone": event.phone,
          "role": "DRIVER",
        }),
      );

      final data = jsonDecode(response.body);
      print(data);

      if (response.statusCode == 200) {
        bool isNewUser = data["data"]["newUser"] ?? false;

        emit(AuthSuccess(
          isNewUser: isNewUser,
          phone: event.phone,
        ));
      } else {
        emit(AuthFailure(data["message"] ?? "Something went wrong"));
      }
    } catch (e) {
      emit(AuthFailure("Network error: $e"));
    }
  }

  Future<void> _verifyOtp(VerifyOtp event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      print("📡 POST → ${ApiEndpoints.validateOtp}");
      print(
          "📡 phone,otp,role → ${event.phone} _ ${event.otp} _ ${event.role}");

      final response = await http.post(
        Uri.parse(ApiEndpoints.validateOtp),
        headers: {
          "Accept-Language": "en-IN",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "phone": event.phone,
          "otp": event.otp,
          "role": event.role,
        }),
      );

      print("📬 Response Status: ${response.statusCode}");
      print("🧾 Raw body: ${response.body}");

      if (response.statusCode == 200 && response.body.trim().startsWith('{')) {
        final data = jsonDecode(response.body);
        print("✅ OTP Validation Response: $data");

        final token = data["token"];
        print("Token ::: $token");
        final isNewUser = data["newUser"] ?? false;

        if (token != null && token is String) {
          await SharedPrefHelper.saveAuthToken(token);
          await SharedPrefHelper.setUserMobile(event.phone);
          print("🔒 Token saved successfully: $token");
          emit(OtpVerifiedSuccess(isNewUser: isNewUser));
        } else {
          emit(const AuthFailure("Missing token in response"));
        }
      } else {
        emit(AuthFailure("Server error (${response.statusCode})"));
      }
    } catch (e) {
      print("E : $e");
      emit(AuthFailure("Network error: $e"));
    }
  }

  Future<void> _registerUser(
      RegisterUser event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      final token = await SharedPrefHelper.getAuthToken();
      final message = await AuthRepository().registerUser(event.request, token);
      print("Register message ::: $message");
      if(message == 'Registration successful'){
        emit(RegisterSuccess(message));
      } else{
        emit(const AuthFailure('Registration failed'));
      }
    } catch (e) {
      print("Register failed message ::: ${e.toString()}");
      emit(AuthFailure(e.toString()));
    }
  }
}
