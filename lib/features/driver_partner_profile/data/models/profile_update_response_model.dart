import '../../domain/entities/profile_update_response.dart';

/// Data model for profile update response
class ProfileUpdateResponseModel extends ProfileUpdateResponse {
  ProfileUpdateResponseModel({
    required super.success,
    super.message,
    super.data,
  });

  factory ProfileUpdateResponseModel.fromJson(Map<String, dynamic> json) {
    return ProfileUpdateResponseModel(
      success: json['success'] ?? false,
      message: json['message'],
      data: json['data'],
    );
  }

  factory ProfileUpdateResponseModel.fromHttpResponse(int statusCode, Map<String, dynamic>? json) {
    return ProfileUpdateResponseModel(
      success: statusCode >= 200 && statusCode < 300,
      message: json?['message'] ?? (statusCode >= 200 && statusCode < 300 ? 'Profile updated successfully' : 'Failed to update profile'),
      data: json,
    );
  }
}

