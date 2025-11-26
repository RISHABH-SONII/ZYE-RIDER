import '../entities/profile_update_request.dart';
import '../entities/profile_update_response.dart';
import '../repositories/profile_repository.dart';

/// Use case for updating user profile
class UpdateProfileUseCase {
  final ProfileRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<ProfileUpdateResponse> call(ProfileUpdateRequest request) {
    return repository.updateProfile(request);
  }
}

