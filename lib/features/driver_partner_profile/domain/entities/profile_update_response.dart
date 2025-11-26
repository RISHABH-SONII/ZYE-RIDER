/// Domain entity for profile update response
class ProfileUpdateResponse {
  final bool success;
  final String? message;
  final Map<String, dynamic>? data;

  ProfileUpdateResponse({
    required this.success,
    this.message,
    this.data,
  });
}

