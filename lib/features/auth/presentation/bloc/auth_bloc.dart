import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:zye_rides/core/constants/api_endpoints.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<SendLoginOtp>(_sendOtp);
    on<AuthReset>((event, emit) => emit(AuthInitial()));
  }

  Future<void> _sendOtp(
      SendLoginOtp event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.login),
        headers: {
          "Accept-Language": "en-IN",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "phone": event.phone,
          "appType": "driver",
        }),
      );

      final data = jsonDecode(response.body);
      print(data);

      if (response.statusCode == 200) {
        bool isNew = data["isNewUser"] ?? false;

        emit(AuthSuccess(
          isNewUser: isNew,
          phone: event.phone,
        ));
      } else {
        emit(AuthFailure(data["message"] ?? "Something went wrong"));
      }
    } catch (e) {
      emit(AuthFailure("Network error: $e"));
    }
  }
}
