import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'language_event.dart';
import 'language_state.dart';
import 'package:zye_rides/core/config/app_config.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  LanguageBloc() : super(const LanguageState(locale: Locale('en'))) {
    on<LoadLanguage>(_onLoadLanguage);
    on<ChangeLanguage>(_onChangeLanguage);
  }

  Future<void> _onLoadLanguage(
      LoadLanguage event, Emitter<LanguageState> emit) async {

    emit(state.copyWith(isLoading: true));

    final prefs = await SharedPreferences.getInstance();

    String langCode = prefs.getString("currentLanguageKey") ??
        AppConfig.languageDefault;

    emit(state.copyWith(
      locale: Locale(langCode),
      isLoading: false,
    ));
  }

  Future<void> _onChangeLanguage(
      ChangeLanguage event, Emitter<LanguageState> emit) async {

    if (event.save) {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString("currentLanguageKey", event.langCode);
    }

    emit(state.copyWith(locale: Locale(event.langCode)));
  }
}
