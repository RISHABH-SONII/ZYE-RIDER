import 'dart:io';

/// Domain entity for profile update request
class ProfileUpdateRequest {
  final String name;
  final String email;
  final String phoneNumber;
  final String gender;
  final String primaryVehicleType;
  final List<VehicleInfo> vehicles;
  final String? dateOfBirth;
  final String? detailedAddress;
  final String? city;
  final String? state;
  final String? country;
  final String? systemGeneratedOtp;
  final String? enteredOtp;
  final List<String> roles;
  final String? tcAccepted;
  final String? deviceDetails;
  
  // File paths for upload
  final File? photo;
  final File? govtId;
  final File? drivingLicense;
  final File? insurance;
  final File? carPhotoWithNumberPlate;
  final File? regCertificate;
  final File? businessLicense;
  final File? tradeLicense;
  
  // URLs if files already uploaded
  final String? govtIdURL;
  final String? drivingLicenseURL;
  final String? insuranceURL;
  final String? photoURL;
  final String? carPhotoWithNumberPlateURL;
  final String? regCertificateURL;
  final String? businessLicenseURL;
  final String? tradeLicenseURL;

  ProfileUpdateRequest({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.gender,
    required this.primaryVehicleType,
    required this.vehicles,
    this.dateOfBirth,
    this.detailedAddress,
    this.city,
    this.state,
    this.country,
    this.systemGeneratedOtp,
    this.enteredOtp,
    this.roles = const ['DRIVER'],
    this.tcAccepted,
    this.deviceDetails,
    this.photo,
    this.govtId,
    this.drivingLicense,
    this.insurance,
    this.carPhotoWithNumberPlate,
    this.regCertificate,
    this.businessLicense,
    this.tradeLicense,
    this.govtIdURL,
    this.drivingLicenseURL,
    this.insuranceURL,
    this.photoURL,
    this.carPhotoWithNumberPlateURL,
    this.regCertificateURL,
    this.businessLicenseURL,
    this.tradeLicenseURL,
  });
}

class VehicleInfo {
  final String? vehicleId;
  final String vehicleType;
  final String registrationNumber;
  final String? make;
  final String? model;
  final int? year;

  VehicleInfo({
    this.vehicleId,
    required this.vehicleType,
    required this.registrationNumber,
    this.make,
    this.model,
    this.year,
  });
}

