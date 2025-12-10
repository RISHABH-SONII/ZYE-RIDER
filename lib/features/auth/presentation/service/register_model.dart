// import 'dart:io';
//
// class RegisterUserRequest {
//   final String name;
//   final String email;
//   final String phone;
//   final String gender;
//   final String vehicleType;
//   final String dob;
//   final String address;
//   final String city;
//   final String state;
//   final String country;
//   final String deviceDetails;
//
//   final File? govtId;
//   final File? drivingLicense;
//   final File? insurance;
//   final File? photo;
//   final File? carPhotoWithNumberPlate;
//   final File? regCertificate;
//   final File? businessLicense;
//   final File? tradeLicense;
//
//   RegisterUserRequest({
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.gender,
//     required this.vehicleType,
//     required this.dob,
//     required this.address,
//     required this.city,
//     required this.state,
//     required this.country,
//     required this.deviceDetails,
//     this.govtId,
//     this.drivingLicense,
//     this.insurance,
//     this.photo,
//     this.carPhotoWithNumberPlate,
//     this.regCertificate,
//     this.businessLicense,
//     this.tradeLicense,
//   });
// }

import 'dart:io';

class RegisterUserRequest {
  final String name;
  final String email;
  final String phone;
  final String gender;
  final String vehicleType;
  final String dob;
  final String address;
  final String city;
  final String state;
  final String country;
  final String deviceDetails;

  // NEW
  final String vehicleModel;
  final String vehicleRegNo;

  final File? govtId;
  final File? drivingLicense;
  final File? insurance;
  final File? photo;
  final File? carPhotoWithNumberPlate;
  final File? regCertificate;
  final File? businessLicense;
  final File? tradeLicense;

  RegisterUserRequest({
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    required this.vehicleType,
    required this.dob,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.deviceDetails,
    required this.vehicleModel,
    required this.vehicleRegNo,
    this.govtId,
    this.drivingLicense,
    this.insurance,
    this.photo,
    this.carPhotoWithNumberPlate,
    this.regCertificate,
    this.businessLicense,
    this.tradeLicense,
  });

  @override
  String toString() {
    return '''
RegisterUserRequest(
  name: $name,
  email: $email,
  phone: $phone,
  gender: $gender,
  vehicleType: $vehicleType,
  dob: $dob,
  address: $address,
  city: $city,
  state: $state,
  country: $country,
  deviceDetails: $deviceDetails,
  vehicleModel: $vehicleModel,
  vehicleRegNo: $vehicleRegNo,
  govtId: ${govtId?.path},
  drivingLicense: ${drivingLicense?.path},
  insurance: ${insurance?.path},
  photo: ${photo?.path},
  carPhotoWithNumberPlate: ${carPhotoWithNumberPlate?.path},
  regCertificate: ${regCertificate?.path},
  businessLicense: ${businessLicense?.path},
  tradeLicense: ${tradeLicense?.path}
)
''';
  }
}
