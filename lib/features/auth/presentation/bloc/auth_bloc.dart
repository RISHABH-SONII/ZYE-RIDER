import 'dart:convert';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/features/auth/presentation/service/authRepo.dart';

import '../../../../core/helpers/shared_pref_helper/shared_pref_helper.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/loading_screen_OL.dart';
import '../../data/repositories/auth_impl_repo.dart';
import '../../domain/usecases/auth_case.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthCase _authCase = AuthCase(AuthRemoteImpl());

  AuthBloc() : super(AuthInitial()) {
    on<SendLoginOtp>(_sendOtp);
    on<VerifyOtp>(_verifyOtp);
    on<RegisterUser>(_registerUser);
    on<UpdateFcmToken>(_updateFcmToken);
    on<FetchUserProfile>(_fetchUserProfile);
    on<AuthReset>((event, emit) => emit(AuthInitial()));
  }

  Future<void> _sendOtp(SendLoginOtp event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    LoadingScreenOL().show();

    final body = {
      "phone": event.phone,
      "role": "DRIVER",
    };

    final result = await _authCase.loginCall(body);

    result.fold(
      (error) {
        LoadingScreenOL().hide();
        AppToast.error(event.context, error.message ?? "Login failed");
        emit(AuthFailure(error.message ?? ""));
      },
      (data) {
        final isNewUser = data.data?.newUser ?? false;
        emit(AuthSuccess(isNewUser: isNewUser, phone: event.phone));
        LoadingScreenOL().hide();
      },
    );
  }

  Future<void> _verifyOtp(VerifyOtp event, Emitter<AuthState> emit) async {
    LoadingScreenOL().show();
    final body = {
      "phone": event.phone,
      "otp": event.otp,
      "role": event.role,
    };

    final result = await _authCase.validateOtpCall(body);

    await result.fold(
      (error) {
        print("ERROR OTP : ${error.message}");
        LoadingScreenOL().hide();
        AppToast.error(event.context, error.message ?? "OTP verification failed");
        //AppToast.success(event.context, error.message ?? "OTP verification failed");
        emit(AuthFailure(error.message ?? ""));
      },
      (data) async {
        final token = data.token;
        final isNewUser = data.newUser ?? false;

        if (token != null) {
          await SharedPrefHelper.saveAuthToken(token);
          await SharedPrefHelper.setUserMobile(event.phone);
          AppToast.success(event.context, "OTP verified");
          emit(OtpVerifiedSuccess(isNewUser: isNewUser));
        } else {
          emit(const AuthFailure("Missing token in response"));
        }
        LoadingScreenOL().hide();
      },
    );
  }

  Future<void> _registerUser(RegisterUser event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      final token = await SharedPrefHelper.getAuthToken();
      final message = await AuthRepository().registerUser(event.request, token);
      print("Register message ::: $message");
      if (message == 'Registration successful') {
        emit(RegisterSuccess(message));
      } else {
        emit(const AuthFailure('Registration failed'));
      }
    } catch (e) {
      print("Register failed message ::: ${e.toString()}");
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _fetchUserProfile(FetchUserProfile event, Emitter<AuthState> emit) async {
    try {
      final cachedId = await SharedPrefHelper.getUserProfileID();
      if (cachedId.isNotEmpty) {
        print('🔁 Driver ID already cached: $cachedId');
        return;
      }

      final token = await SharedPrefHelper.getAuthToken();
      if (token.isEmpty) {
        print('⚠️ No auth token available, cannot prefetch profile.');
        return;
      }

      final mobile = event.phone.isNotEmpty == true
          ? event.phone
          : await SharedPrefHelper.getUserMobile();
      if (mobile.isEmpty) {
        print('⚠️ No phone number available to fetch profile.');
        return;
      }
      LoadingScreenOL().show();
      final body = {"auth": token, "lang": "en"};
      final result = await _authCase.getUserProfileCall(mobile, body);

      result.fold(
        (error) {
          LoadingScreenOL().hide();
          AppToast.error(event.context, error.message ?? "Failed to fetch profile");
          print('⚠️ Prefetch profile failed: ${error.message}');
        },
        (user) async {
          await SharedPrefHelper.saveUserProfile(
            name: user.name ?? "",
            phone: user.phoneNumber ?? "",
            email: user.email ?? "",
            vehicleType: user.vehicles.toString() ?? "",
            gender: user.gender ?? "",
            dob: user.dateOfBirth ?? "",
            address: user.detailedAddress ?? "",
            city: user.city ?? "",
            state: user.state ?? "",
            country: user.country ?? "",
            profileId: user.id?.toString() ?? "",
            vehicleId: _extractVehicleId(user),
          );
          final savedId = await SharedPrefHelper.getUserProfileID();
          final fcmToken = await SharedPrefHelper.getFcmToken();
          print('✅ Prefetched driver ID: $savedId');
          add(UpdateFcmToken(user.id ?? "", fcmToken ?? ''));
          LoadingScreenOL().hide();
        },
      );

      // final response = await http.get(
      //   Uri.parse('${ApiEndpoints.fetchProfile}/$mobile'),
      //   headers: {
      //     "Authorization": "Bearer $token",
      //     "accept": "application/json",
      //   },
      // );

      // print('👤 Prefetch profile status: ${response.statusCode}');
      // print('👤 Prefetch profile body: ${response.body}');
      //
      // if (response.statusCode == 200) {
      //   final data = jsonDecode(response.body);
      //   final user = data;
      //   await SharedPrefHelper.saveUserProfile(
      //     name: user["name"] ?? "",
      //     phone: user["phoneNumber"] ?? "",
      //     email: user["email"] ?? "",
      //     vehicleType: user["vehicleType"] ?? "",
      //     gender: user["gender"] ?? "",
      //     dob: user["dateOfBirth"] ?? "",
      //     address: user["detailedAddress"] ?? "",
      //     city: user["city"] ?? "",
      //     state: user["state"] ?? "",
      //     country: user["country"] ?? "",
      //     profileId: user['id']?.toString() ?? "",
      //     vehicleId: _extractVehicleId(user),
      //   );
      //   final savedId = await SharedPrefHelper.getUserProfileID();
      //   final fcmToken = await SharedPrefHelper.getFcmToken();
      //   print('✅ Prefetched driver ID: $savedId');
      //   add(UpdateFcmToken(user['id'], fcmToken!));
      // } else {
      //   print('⚠️ Prefetch profile failed: ${response.body}');
      // }
    } catch (e) {
      print('❌ Prefetch profile error: $e');
    }
  }

  String _extractVehicleId(dynamic user) {
    try {
      final vehicles = user?['vehicles'];
      if (vehicles is List && vehicles.isNotEmpty) {
        final first = vehicles.first;
        if (first is Map<String, dynamic>) {
          return (first['vehicleId'] ?? first['id'] ?? first['vehicle_id'] ?? '')
              .toString();
        }
      }
    } catch (e) {
      print('⚠️ Unable to parse vehicleId: $e');
    }
    return '';
  }

  Future<void> _updateFcmToken(UpdateFcmToken event, Emitter<AuthState> emit) async {
    if (event.userId == null || event.userId.isEmpty) {
      print("⚠️ No userId found, skipping FCM registration");
      return;
    }

    final fcmToken = await SharedPrefHelper.getFcmToken();
    if (fcmToken == null || fcmToken.isEmpty) {
      print('⚠️ No FCM token found, skipping registration');
      return;
    }

    final body = jsonEncode({
      "userId": event.userId,
      "role": "DRIVER",
      "fcmToken": fcmToken,
      "platform": Platform.isAndroid ? "ANDROID" : "IOS",
      "deviceInfo": "deviceInfo",
      'auth': event.token.trim(),
    });

    try {
      final response = await http.post(Uri.parse(ApiEndpoints.registerFcmToken),
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer ${event.token}',
            'Accept-Language': 'en',
          },
          body: body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final decodedResponse = jsonDecode(response.body);
        print("✅ FCM token registered successfully:");
      }
    } catch (e) {
      print("⚠️ Exception while registering FCM token: $e");
    }
  }
}
