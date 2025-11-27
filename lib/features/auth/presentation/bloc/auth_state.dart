// abstract class AuthState {}
//
// class AuthInitial extends AuthState {}
//
// class AuthLoading extends AuthState {}
//
// class AuthSuccess extends AuthState {
//   final Map<String, dynamic> data;
//   AuthSuccess(this.data);
// }
//
// class AuthFailure extends AuthState {
//   final String message;
//   AuthFailure(this.message);
// }

import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final bool isNewUser;
  final String phone;

  const AuthSuccess({required this.isNewUser, required this.phone});

  @override
  List<Object?> get props => [isNewUser, phone];
}

class OtpVerifiedSuccess extends AuthState {
  final bool isNewUser;

  const OtpVerifiedSuccess({required this.isNewUser});

  @override
  List<Object?> get props => [isNewUser];
}

class RegisterSuccess extends AuthState {
  final String message;

  const RegisterSuccess(this.message);

  @override
  List<Object?> get props => [message];
}


class AuthFailure extends AuthState {
  final String message;

  const AuthFailure(this.message);

  @override
  List<Object?> get props => [message];
}
