// import 'dart:io';
// import 'package:http/http.dart' as http;
// import 'package:zye_rides/features/auth/presentation/service/register_model.dart';
//
// class AuthRepository {
//
//   Future<String> registerUser(RegisterUserRequest req, String token) async {
//     final uri = Uri.parse("https://conv.zye.one/zyepartner/user/v1/create");
//
//     final request = http.MultipartRequest("POST", uri);
//
//     request.headers.addAll({
//       "Accept-Language": "en",
//       "Authorization": "Bearer $token",
//     });
//
//     // Add form fields
//     request.fields["name"] = req.name;
//     request.fields["email"] = req.email;
//     request.fields["phoneNumber"] = req.phone;
//     request.fields["gender"] = req.gender;
//     request.fields["primaryVehicleType"] = req.vehicleType;
//     request.fields["dateOfBirth"] = req.dob;
//     request.fields["detailedAddress"] = req.address;
//     request.fields["city"] = req.city;
//     request.fields["state"] = req.state;
//     request.fields["country"] = req.country;
//     request.fields["roles[0]"] = "DRIVER";
//     request.fields["roles[1]"] = "PARTNER";
//     request.fields["tcAccepted"] = "true";
//     request.fields["deviceDetails"] = req.deviceDetails;
//
//     // Add files (only if not null)
//     Future<void> addFile(String field, File? file) async {
//       if (file != null) {
//         request.files.add(
//           await http.MultipartFile.fromPath(field, file.path),
//         );
//       }
//     }
//
//     await addFile("documentRequestDTO.govtId", req.govtId);
//     await addFile("documentRequestDTO.drivingLicense", req.drivingLicense);
//     await addFile("documentRequestDTO.insurance", req.insurance);
//     await addFile("documentRequestDTO.photo", req.photo);
//     await addFile("documentRequestDTO.carWithNumberPlate", req.carPhotoWithNumberPlate);
//     await addFile("documentRequestDTO.regCertificate", req.regCertificate);
//     await addFile("documentRequestDTO.businessLicense", req.businessLicense);
//     await addFile("documentRequestDTO.tradeLicense", req.tradeLicense);
//
//     final response = await request.send();
//
//     final body = await response.stream.bytesToString();
//
//     print("response in repo ::: ${response} ${body}");
//     if (response.statusCode == 200 || response.statusCode == 201) {
//       return "Registration successful";
//     } else {
//       return "Registration failed: $body";
//     }
//   }
// }

import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'package:zye_rides/features/auth/presentation/service/register_model.dart';

class AuthRepository {
  Future<String> registerUser(RegisterUserRequest req, String token) async {
    try{
      final uri = Uri.parse(ApiEndpoints.register);
      final request = http.MultipartRequest("POST", uri);

      request.headers.addAll({
        "Accept-Language": "en",
        "Authorization": "Bearer $token",
      });

      // Basic fields
      request.fields["name"] = req.name;
      request.fields["email"] = req.email;
      request.fields["phoneNumber"] = req.phone;
      request.fields["gender"] = req.gender;
      request.fields["primaryVehicleType"] = req.vehicleType;
      request.fields["dateOfBirth"] = req.dob;
      request.fields["detailedAddress"] = req.address;
      request.fields["city"] = req.city;
      request.fields["state"] = req.state;
      request.fields["country"] = req.country;
      request.fields["roles[0]"] = "DRIVER";
      request.fields["roles[1]"] = "PARTNER";
      request.fields["tcAccepted"] = "true";
      request.fields["deviceDetails"] = req.deviceDetails;

      // Vehicle details
      request.fields["vehicles[0].model"] = req.vehicleModel;
      request.fields["vehicles[0].registrationNumber"] = req.vehicleRegNo;

      // File helper
      Future<void> addFile(String field, File? file) async {
        if (file != null) {
          request.files.add(await http.MultipartFile.fromPath(field, file.path));
        }
      }

      await addFile("documentRequestDTO.govtId", req.govtId);
      await addFile("documentRequestDTO.drivingLicense", req.drivingLicense);
      await addFile("documentRequestDTO.insurance", req.insurance);
      await addFile("documentRequestDTO.photo", req.photo);
      await addFile("documentRequestDTO.carWithNumberPlate", req.carPhotoWithNumberPlate);
      await addFile("documentRequestDTO.regCertificate", req.regCertificate);
      await addFile("documentRequestDTO.businessLicense", req.businessLicense);
      await addFile("documentRequestDTO.tradeLicense", req.tradeLicense);

      // Send request
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      final body = response.body;

      print("REGISTER RESPONSE::: ${response.statusCode}  $body");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return "Registration successful";
      } else {
        return "Registration failed: $body";
      }
    }catch(e) {
      print("Error in multipart :: ${e.toString()}");
      return "Registration failed: ${e.toString()}";
    }
  }
}

