import 'dart:convert';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper.dart';
import 'package:zye_rides/core/widgets/loading_screen_OL.dart';
import 'package:zye_rides/features/driver_partner_profile/presentation/helper/updateProfile_model.dart';
import 'profile_event.dart';
import 'profile_state.dart';
import 'package:http/http.dart' as http;

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(const ProfileInitial()) {
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<FetchUserProfile>(_fetchUserProfile);
    on<ResetProfileEvent>(_onResetProfile);
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileLoading());

    try {
      final token = await SharedPrefHelper.getAuthToken();

      final uri = Uri.parse(ApiEndpoints.updateProfile);

      final request = http.MultipartRequest("PUT", uri);

      request.headers.addAll({
        "Authorization": "Bearer $token",
        "Accept-Language": "en",
      });

      // *********** NORMAL FIELDS ***********
      request.fields["name"] = event.request.name;
      request.fields["email"] = event.request.email;
      request.fields["phoneNumber"] = event.request.phone;
      request.fields["roles[0]"] = "DRIVER";

      // *********** FILE FIELDS ***********
      Future<void> addFile(String field, File? file) async {
        if (file != null) {
          request.files.add(
            await http.MultipartFile.fromPath(field, file.path),
          );
        }
      }

      await addFile("documentRequestDTO.photo", event.request.photo);
      await addFile("documentRequestDTO.govtId", event.request.govtId);
      await addFile(
          "documentRequestDTO.drivingLicense", event.request.drivingLicense);
      await addFile("documentRequestDTO.insurance", event.request.insurance);
      await addFile(
          "documentRequestDTO.carWithNumberPlate", event.request.carPhoto);
      await addFile("documentRequestDTO.regCertificate", event.request.rcBook);
      await addFile(
          "documentRequestDTO.businessLicense", event.request.businessLicense);
      await addFile(
          "documentRequestDTO.tradeLicense", event.request.tradeLicense);

      // *********** SEND REQUEST ***********
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200 && decoded["status"] == "success") {
        print("Update profile updated all data successfully");
        emit(ProfileUpdateSuccess(decoded["message"]));

      } else {
        print("Update profile under else");
        emit(ProfileUpdateFailure(decoded["message"] ?? "Update failed"));
      }
    } catch (e) {
      print("Update profile under catch");
      emit(ProfileUpdateFailure('Error: $e'));
    }
  }

  Future<void> _fetchUserProfile(
      FetchUserProfile event, Emitter<ProfileState> emit) async {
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

      final response = await http.get(
        Uri.parse("${ApiEndpoints.fetchProfile}/$mobile"),
        headers: {"Authorization": "Bearer $token"},
      );

      LoadingScreenOL().hide();

      if (response.statusCode != 200) {
        print("❌ Error fetching profile: ${response.body}");
        return;
      }

      final decoded = jsonDecode(response.body);

      // backend returns objects under "data"
      final data = decoded["data"];
      if (data == null) {
        print("⚠️ No profile data returned.");
        return;
      }

      // Convert JSON to model
      final user = FetchProfileResponse.fromJson(data);

      // Save to SharedPreferences
      await SharedPrefHelper.saveUserProfile(
        name: user.name ?? "",
        phone: user.phoneNumber ?? "",
        email: user.email ?? "",
        vehicleType: user.vehicles?.isNotEmpty == true
            ? user.vehicles![0].model ?? ""
            : "",
        gender: user.gender?.toString() ?? "",
        dob: user.dateOfBirth ?? "",
        address: user.detailedAddress ?? "",
        city: user.city ?? "",
        state: user.state?.toString() ?? "",
        country: user.country?.toString() ?? "",
        profileId: user.id ?? "",
        vehicleId: user.vehicles?.isNotEmpty == true
            ? user.vehicles![0].registrationNumber ?? ""
            : "",
        isDocumentUploaded: (user.documentUrls != null && user.documentUrls!.isNotEmpty),
        // isDocumentUploaded: user.documentUrls?.isNotEmpty ?? false,
      );
      print("✅ Profile refreshed & saved locally");

    } catch (e) {
      LoadingScreenOL().hide();
      print('❌ Prefetch profile error: $e');
    }
  }

  // Future<void> _onUpdateProfile(
  //   UpdateProfileEvent event,
  //   Emitter<ProfileState> emit,
  // ) async
  // {
  //   emit(const ProfileLoading());
  //
  //   try {
  //     final token = await SharedPrefHelper.getAuthToken();
  //
  //     final body = jsonEncode(
  //         {
  //           "name": event.request.name,
  //           "email": event.request.email,
  //           "phoneNumber": event.request.phone,
  //           "roles": ["DRIVER"]
  //         }
  //     );
  //
  //     final response = await http.put(Uri.parse(ApiEndpoints.updateProfile),
  //         headers: {
  //           "Content-Type": "application/json",
  //           "Authorization": "Bearer $token",
  //           "Accept-Language": "en",
  //         },
  //         body: body,
  //     );
  //
  //     final decodedJson = jsonDecode(response.body);
  //     if (response.statusCode == 200 && decodedJson["status"] == "success") {
  //       emit(ProfileUpdateSuccess(
  //           decodedJson["message"] ?? 'Profile updated successfully'));
  //     } else {
  //       print("Response Status Code: ${response.statusCode}");
  //       print("Response Message: ${decodedJson["message"]}");
  //       emit(ProfileUpdateFailure(
  //           decodedJson["message"] ?? 'Failed to update profile'));
  //     }
  //   } catch (e) {
  //     emit(ProfileUpdateFailure('Error: $e'));
  //   }
  // }

  void _onResetProfile(
    ResetProfileEvent event,
    Emitter<ProfileState> emit,
  ) {
    emit(const ProfileInitial());
  }
}
