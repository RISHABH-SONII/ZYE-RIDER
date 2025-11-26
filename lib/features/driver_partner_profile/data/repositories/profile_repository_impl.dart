import '../../domain/entities/profile_update_request.dart';
import '../../domain/entities/profile_update_response.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';
import '../models/profile_update_request_model.dart';

/// Repository implementation for profile operations
class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<ProfileUpdateResponse> updateProfile(ProfileUpdateRequest request) async {
    final requestModel = ProfileUpdateRequestModel(
      name: request.name,
      email: request.email,
      phoneNumber: request.phoneNumber,
      gender: request.gender,
      primaryVehicleType: request.primaryVehicleType,
      vehicles: request.vehicles,
      dateOfBirth: request.dateOfBirth,
      detailedAddress: request.detailedAddress,
      city: request.city,
      state: request.state,
      country: request.country,
      systemGeneratedOtp: request.systemGeneratedOtp,
      enteredOtp: request.enteredOtp,
      roles: request.roles,
      tcAccepted: request.tcAccepted,
      deviceDetails: request.deviceDetails,
      photo: request.photo,
      govtId: request.govtId,
      drivingLicense: request.drivingLicense,
      insurance: request.insurance,
      carPhotoWithNumberPlate: request.carPhotoWithNumberPlate,
      regCertificate: request.regCertificate,
      businessLicense: request.businessLicense,
      tradeLicense: request.tradeLicense,
      govtIdURL: request.govtIdURL,
      drivingLicenseURL: request.drivingLicenseURL,
      insuranceURL: request.insuranceURL,
      photoURL: request.photoURL,
      carPhotoWithNumberPlateURL: request.carPhotoWithNumberPlateURL,
      regCertificateURL: request.regCertificateURL,
      businessLicenseURL: request.businessLicenseURL,
      tradeLicenseURL: request.tradeLicenseURL,
    );

    return await remoteDataSource.updateProfile(requestModel);
  }
}

