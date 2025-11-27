import 'package:equatable/equatable.dart';
import 'package:zye_rides/features/driver_partner_profile/presentation/helper/updateProfile_model.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class UpdateProfileEvent extends ProfileEvent {
  final UpdateUserRequest request;
  const UpdateProfileEvent(this.request);

  @override
  List<Object?> get props => [request];
}

class ResetProfileEvent extends ProfileEvent {
  const ResetProfileEvent();
}

