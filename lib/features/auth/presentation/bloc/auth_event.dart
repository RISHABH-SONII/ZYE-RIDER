import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class SendLoginOtp extends AuthEvent {
  final String phone;
  final String countryCode;

  const SendLoginOtp({
    required this.phone,
    required this.countryCode,
  });

  @override
  List<Object?> get props => [phone, countryCode];
}

class AuthReset extends AuthEvent {}
