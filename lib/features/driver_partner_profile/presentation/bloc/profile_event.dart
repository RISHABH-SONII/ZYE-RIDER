import 'package:equatable/equatable.dart';
import '../../domain/entities/profile_update_request.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class UpdateProfileEvent extends ProfileEvent {
  final ProfileUpdateRequest request;

  const UpdateProfileEvent(this.request);

  @override
  List<Object?> get props => [request];
}

class ResetProfileEvent extends ProfileEvent {
  const ResetProfileEvent();
}

