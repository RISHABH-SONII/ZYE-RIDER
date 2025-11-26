import '../entities/profile_update_request.dart';
import '../entities/profile_update_response.dart';

/// Repository interface for profile operations
abstract class ProfileRepository {
  Future<ProfileUpdateResponse> updateProfile(ProfileUpdateRequest request);
}

