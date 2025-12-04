import 'dart:io';

class UpdateUserRequest {
  final String name;
  final String email;
  final String phone;

  // file objects
  final File? photo;
  final File? govtId;
  final File? drivingLicense;
  final File? insurance;
  final File? carPhoto;
  final File? rcBook;
  final File? businessLicense;
  final File? tradeLicense;

  UpdateUserRequest({
    required this.name,
    required this.email,
    required this.phone,
    this.photo,
    this.govtId,
    this.drivingLicense,
    this.insurance,
    this.carPhoto,
    this.rcBook,
    this.businessLicense,
    this.tradeLicense,
  });
}

class FetchProfileResponse {
  String? phoneNumber;
  String? id;
  String? name;
  String? email;
  dynamic phoneNumberDuringRegistration;
  dynamic systemGeneratedOtp;
  String? otpExpiration;
  bool? phoneVerified;
  String? dateOfBirth;
  dynamic gender;
  String? deviceDetails;
  String? detailedAddress;
  String? city;
  dynamic state;
  dynamic country;
  dynamic currentCity;
  dynamic currentState;
  dynamic currentCountry;
  List<String>? roles;
  String? tcAccepted;
  String? createdOn;
  String? status;
  String? kycStatus;
  dynamic kycUpdatedAt;
  String? correlationId;
  dynamic createdBy;
  dynamic updatedBy;
  List<String>? documentUrls;
  List<Vehicles>? vehicles;

  FetchProfileResponse(
      {this.phoneNumber,
        this.id,
        this.name,
        this.email,
        this.phoneNumberDuringRegistration,
        this.systemGeneratedOtp,
        this.otpExpiration,
        this.phoneVerified,
        this.dateOfBirth,
        this.gender,
        this.deviceDetails,
        this.detailedAddress,
        this.city,
        this.state,
        this.country,
        this.currentCity,
        this.currentState,
        this.currentCountry,
        this.roles,
        this.tcAccepted,
        this.createdOn,
        this.status,
        this.kycStatus,
        this.kycUpdatedAt,
        this.correlationId,
        this.createdBy,
        this.updatedBy,
        this.documentUrls,
        this.vehicles});

  FetchProfileResponse.fromJson(Map<String, dynamic> json) {
    phoneNumber = json['phoneNumber'];
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phoneNumberDuringRegistration = json['phoneNumberDuringRegistration'];
    systemGeneratedOtp = json['systemGeneratedOtp'];
    otpExpiration = json['otpExpiration'];
    phoneVerified = json['phoneVerified'];
    dateOfBirth = json['dateOfBirth'];
    gender = json['gender'];
    deviceDetails = json['deviceDetails'];
    detailedAddress = json['detailedAddress'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
    currentCity = json['currentCity'];
    currentState = json['currentState'];
    currentCountry = json['currentCountry'];
    roles = json['roles'].cast<String>();
    tcAccepted = json['tcAccepted'];
    createdOn = json['createdOn'];
    status = json['status'];
    kycStatus = json['kycStatus'];
    kycUpdatedAt = json['kycUpdatedAt'];
    correlationId = json['correlationId'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    documentUrls = json['documentUrls'].cast<String>();
    if (json['vehicles'] != null) {
      vehicles = <Vehicles>[];
      json['vehicles'].forEach((v) {
        vehicles!.add(Vehicles.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['phoneNumber'] = phoneNumber;
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['phoneNumberDuringRegistration'] = phoneNumberDuringRegistration;
    data['systemGeneratedOtp'] = systemGeneratedOtp;
    data['otpExpiration'] = otpExpiration;
    data['phoneVerified'] = phoneVerified;
    data['dateOfBirth'] = dateOfBirth;
    data['gender'] = gender;
    data['deviceDetails'] = deviceDetails;
    data['detailedAddress'] = detailedAddress;
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    data['currentCity'] = currentCity;
    data['currentState'] = currentState;
    data['currentCountry'] = currentCountry;
    data['roles'] = roles;
    data['tcAccepted'] = tcAccepted;
    data['createdOn'] = createdOn;
    data['status'] = status;
    data['kycStatus'] = kycStatus;
    data['kycUpdatedAt'] = kycUpdatedAt;
    data['correlationId'] = correlationId;
    data['createdBy'] = createdBy;
    data['updatedBy'] = updatedBy;
    data['documentUrls'] = documentUrls;
    if (vehicles != null) {
      data['vehicles'] = vehicles!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Vehicles {
  String? model;
  String? registrationNumber;

  Vehicles({this.model, this.registrationNumber});

  Vehicles.fromJson(Map<String, dynamic> json) {
    model = json['model'];
    registrationNumber = json['registrationNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['model'] = model;
    data['registrationNumber'] = registrationNumber;
    return data;
  }
}

