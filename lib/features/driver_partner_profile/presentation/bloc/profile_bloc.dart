import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final UpdateProfileUseCase updateProfileUseCase;

  ProfileBloc(this.updateProfileUseCase) : super(const ProfileInitial()) {
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<ResetProfileEvent>(_onResetProfile);
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileLoading());

    try {
      final response = await updateProfileUseCase(event.request);

      if (response.success) {
        emit(ProfileUpdateSuccess(response.message ?? 'Profile updated successfully'));
      } else {
        print("Response : ${response.data}");
        emit(ProfileUpdateFailure(response.message ?? 'Failed to update profile'));
      }
    } catch (e) {
      emit(ProfileUpdateFailure('Error: $e'));
    }
  }

  void _onResetProfile(
    ResetProfileEvent event,
    Emitter<ProfileState> emit,
  ) {
    emit(const ProfileInitial());
  }
}

