import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:zye_rides/features/auth/presentation/service/register_model.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class SendLoginOtp extends AuthEvent {
  final String phone;
  final String countryCode;
  final BuildContext context;

  const SendLoginOtp(
      {required this.phone, required this.countryCode, required this.context});

  @override
  List<Object?> get props => [phone, countryCode];
}

class VerifyOtp extends AuthEvent {
  final String phone;
  final String otp;
  final String role;
  final BuildContext context;

  const VerifyOtp(
      {required this.phone,
      required this.otp,
      required this.role,
      required this.context});

  @override
  List<Object?> get props => [phone, otp, role];
}

class RegisterUser extends AuthEvent {
  final RegisterUserRequest request;
  const RegisterUser(this.request);
}

class FetchUserProfile extends AuthEvent {
  final String phone;
  final BuildContext context;

  const FetchUserProfile(this.phone, this.context);
}

class UpdateFcmToken extends AuthEvent {
  final String userId;
  final String token;
  const UpdateFcmToken(this.userId, this.token);
}

class AuthReset extends AuthEvent {}
