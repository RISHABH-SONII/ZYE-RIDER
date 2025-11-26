import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import '../models/profile_update_request_model.dart';
import '../models/profile_update_response_model.dart';

/// Remote data source for profile operations
abstract class ProfileRemoteDataSource {
  Future<ProfileUpdateResponseModel> updateProfile(ProfileUpdateRequestModel request);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  @override
  Future<ProfileUpdateResponseModel> updateProfile(ProfileUpdateRequestModel request) async {
    try {
      final token = await SharedPrefHelper.getAuthToken();
      
      // Create multipart request
      final uri = Uri.parse(ApiEndpoints.updateProfile);
      final multipartRequest = http.MultipartRequest('PUT', uri);
      
      // Add headers
      multipartRequest.headers.addAll({
        'accept': 'application/json',
        'Accept-Language': 'en',
        if (token != null) 'Authorization': 'Bearer $token',
      });

      // Add JSON fields
      final jsonData = request.toJson();
      
      // Add text fields
      multipartRequest.fields['name'] = jsonData['name'] as String;
      multipartRequest.fields['email'] = jsonData['email'] as String;
      multipartRequest.fields['phoneNumber'] = jsonData['phoneNumber'] as String;
      multipartRequest.fields['gender'] = jsonData['gender'] as String;
      multipartRequest.fields['primaryVehicleType'] = jsonData['primaryVehicleType'] as String;
      multipartRequest.fields['vehicles'] = jsonEncode(jsonData['vehicles']);
      multipartRequest.fields['roles'] = jsonEncode(jsonData['roles']);
      
      if (jsonData['dateOfBirth'] != null) {
        multipartRequest.fields['dateOfBirth'] = jsonData['dateOfBirth'] as String;
      }
      if (jsonData['detailedAddress'] != null) {
        multipartRequest.fields['detailedAddress'] = jsonData['detailedAddress'] as String;
      }
      if (jsonData['city'] != null) {
        multipartRequest.fields['city'] = jsonData['city'] as String;
      }
      if (jsonData['state'] != null) {
        multipartRequest.fields['state'] = jsonData['state'] as String;
      }
      if (jsonData['country'] != null) {
        multipartRequest.fields['country'] = jsonData['country'] as String;
      }
      if (jsonData['systemGeneratedOtp'] != null) {
        multipartRequest.fields['systemGeneratedOtp'] = jsonData['systemGeneratedOtp'] as String;
      }
      if (jsonData['enteredOtp'] != null) {
        multipartRequest.fields['enteredOtp'] = jsonData['enteredOtp'] as String;
      }
      if (jsonData['tcAccepted'] != null) {
        multipartRequest.fields['tcAccepted'] = jsonData['tcAccepted'] as String;
      }
      if (jsonData['deviceDetails'] != null) {
        multipartRequest.fields['deviceDetails'] = jsonData['deviceDetails'] as String;
      }

      // Add file uploads
      if (request.photo != null) {
        multipartRequest.files.add(
          await http.MultipartFile.fromPath('photo', request.photo!.path),
        );
      }
      if (request.govtId != null) {
        multipartRequest.files.add(
          await http.MultipartFile.fromPath('govtId', request.govtId!.path),
        );
      }
      if (request.drivingLicense != null) {
        multipartRequest.files.add(
          await http.MultipartFile.fromPath('drivingLicense', request.drivingLicense!.path),
        );
      }
      if (request.insurance != null) {
        multipartRequest.files.add(
          await http.MultipartFile.fromPath('insurance', request.insurance!.path),
        );
      }
      if (request.carPhotoWithNumberPlate != null) {
        multipartRequest.files.add(
          await http.MultipartFile.fromPath('carPhotoWithNumberPlate', request.carPhotoWithNumberPlate!.path),
        );
      }
      if (request.regCertificate != null) {
        multipartRequest.files.add(
          await http.MultipartFile.fromPath('regCertificate', request.regCertificate!.path),
        );
      }
      if (request.businessLicense != null) {
        multipartRequest.files.add(
          await http.MultipartFile.fromPath('businessLicense', request.businessLicense!.path),
        );
      }
      if (request.tradeLicense != null) {
        multipartRequest.files.add(
          await http.MultipartFile.fromPath('tradeLicense', request.tradeLicense!.path),
        );
      }

      // Add URL fields if files are already uploaded
      if (request.govtIdURL != null) {
        multipartRequest.fields['govtIdURL'] = request.govtIdURL!;
      }
      if (request.drivingLicenseURL != null) {
        multipartRequest.fields['drivingLicenseURL'] = request.drivingLicenseURL!;
      }
      if (request.insuranceURL != null) {
        multipartRequest.fields['insuranceURL'] = request.insuranceURL!;
      }
      if (request.photoURL != null) {
        multipartRequest.fields['photoURL'] = request.photoURL!;
      }
      if (request.carPhotoWithNumberPlateURL != null) {
        multipartRequest.fields['carPhotoWithNumberPlateURL'] = request.carPhotoWithNumberPlateURL!;
      }
      if (request.regCertificateURL != null) {
        multipartRequest.fields['regCertificateURL'] = request.regCertificateURL!;
      }
      if (request.businessLicenseURL != null) {
        multipartRequest.fields['businessLicenseURL'] = request.businessLicenseURL!;
      }
      if (request.tradeLicenseURL != null) {
        multipartRequest.fields['tradeLicenseURL'] = request.tradeLicenseURL!;
      }

      // Send request
      final streamedResponse = await multipartRequest.send();
      final response = await http.Response.fromStream(streamedResponse);

      Map<String, dynamic>? responseJson;
      try {
        responseJson = jsonDecode(response.body) as Map<String, dynamic>?;
      } catch (e) {
        // Response might not be JSON
      }

      return ProfileUpdateResponseModel.fromHttpResponse(
        response.statusCode,
        responseJson,
      );
    } catch (e) {
      return ProfileUpdateResponseModel(
        success: false,
        message: 'Network error: $e',
      );
    }
  }
}

