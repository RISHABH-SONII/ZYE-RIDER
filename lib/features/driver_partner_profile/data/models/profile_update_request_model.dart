import 'dart:io';
import '../../domain/entities/profile_update_request.dart';

/// Data model for profile update request
class ProfileUpdateRequestModel extends ProfileUpdateRequest {
  ProfileUpdateRequestModel({
    required super.name,
    required super.email,
    required super.phoneNumber,
    required super.gender,
    required super.primaryVehicleType,
    required super.vehicles,
    super.dateOfBirth,
    super.detailedAddress,
    super.city,
    super.state,
    super.country,
    super.systemGeneratedOtp,
    super.enteredOtp,
    super.roles,
    super.tcAccepted,
    super.deviceDetails,
    super.photo,
    super.govtId,
    super.drivingLicense,
    super.insurance,
    super.carPhotoWithNumberPlate,
    super.regCertificate,
    super.businessLicense,
    super.tradeLicense,
    super.govtIdURL,
    super.drivingLicenseURL,
    super.insuranceURL,
    super.photoURL,
    super.carPhotoWithNumberPlateURL,
    super.regCertificateURL,
    super.businessLicenseURL,
    super.tradeLicenseURL,
  });

  /// Convert to JSON for multipart form data
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'gender': gender,
      'primaryVehicleType': primaryVehicleType,
      'vehicles': vehicles.map((v) => {
        if (v.vehicleId != null) 'vehicleId': v.vehicleId,
        'vehicleType': v.vehicleType,
        'registrationNumber': v.registrationNumber,
        if (v.make != null) 'make': v.make,
        if (v.model != null) 'model': v.model,
        if (v.year != null) 'year': v.year,
      }).toList(),
      if (dateOfBirth != null) 'dateOfBirth': dateOfBirth,
      if (detailedAddress != null) 'detailedAddress': detailedAddress,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      if (country != null) 'country': country,
      if (systemGeneratedOtp != null) 'systemGeneratedOtp': systemGeneratedOtp,
      if (enteredOtp != null) 'enteredOtp': enteredOtp,
      'roles': roles,
      if (tcAccepted != null) 'tcAccepted': tcAccepted,
      if (deviceDetails != null) 'deviceDetails': deviceDetails,
      if (govtIdURL != null) 'govtIdURL': govtIdURL,
      if (drivingLicenseURL != null) 'drivingLicenseURL': drivingLicenseURL,
      if (insuranceURL != null) 'insuranceURL': insuranceURL,
      if (photoURL != null) 'photoURL': photoURL,
      if (carPhotoWithNumberPlateURL != null) 'carPhotoWithNumberPlateURL': carPhotoWithNumberPlateURL,
      if (regCertificateURL != null) 'regCertificateURL': regCertificateURL,
      if (businessLicenseURL != null) 'businessLicenseURL': businessLicenseURL,
      if (tradeLicenseURL != null) 'tradeLicenseURL': tradeLicenseURL,
      'documentRequestDTO': {
        if (photo != null) 'photo': 'file',
        if (govtId != null) 'govtId': 'file',
        if (drivingLicense != null) 'drivingLicense': 'file',
        if (insurance != null) 'insurance': 'file',
        if (carPhotoWithNumberPlate != null) 'carWithNumberPlate': 'file',
        if (regCertificate != null) 'regCertificate': 'file',
        if (businessLicense != null) 'businessLicense': 'file',
        if (tradeLicense != null) 'tradeLicense': 'file',
      },
    };
  }
}

