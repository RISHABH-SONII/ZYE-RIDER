import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'profile_event.dart';
import 'profile_state.dart';
import 'package:http/http.dart' as http;

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(const ProfileInitial()) {
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<ResetProfileEvent>(_onResetProfile);
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileLoading());

    try {
      final token = await SharedPrefHelper.getAuthToken();

      final body = jsonEncode(
          {
            "name": event.request.name,
            "email": event.request.email,
            "phoneNumber": event.request.phone,
            "roles": ["DRIVER"]
          }
      );

      final response = await http.put(Uri.parse(ApiEndpoints.updateProfile),
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
            "Accept-Language": "en",
          },
          body: body);

      final decodedJson = jsonDecode(response.body);
      if (response.statusCode == 200 && decodedJson["status"] == "success") {
        emit(ProfileUpdateSuccess(
            decodedJson["message"] ?? 'Profile updated successfully'));
      } else {
        print("Response Status Code: ${response.statusCode}");
        print("Response Message: ${decodedJson["message"]}");
        emit(ProfileUpdateFailure(
            decodedJson["message"] ?? 'Failed to update profile'));
      }
    } catch (e) {
      emit(ProfileUpdateFailure('Error: $e'));
    }
  }

  void _onResetProfile(
    ResetProfileEvent event,
    Emitter<ProfileState> emit,
  ) {
    emit(const ProfileInitial());
  }
}
