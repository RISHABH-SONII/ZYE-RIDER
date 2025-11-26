import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zye_rides/core/constants/app_strings.dart';
import 'package:zye_rides/core/theme/style.dart';
import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc()
      : super(ThemeState(themeData: appTheme, isDark: false)) {
    on<LoadTheme>(_onLoadTheme);
    on<ToggleTheme>(_onToggleTheme);
  }

  Future<void> _onLoadTheme(
      LoadTheme event, Emitter<ThemeState> emit) async {

    final prefs = await SharedPreferences.getInstance();
    String theme =
        prefs.getString("currentThemeKey") ?? AppStrings.themeLight;

    final bool isDark = theme == AppStrings.themeDark;

    emit(ThemeState(
      themeData: isDark ? darkTheme : appTheme,
      isDark: isDark,
    ));
  }

  Future<void> _onToggleTheme(
      ToggleTheme event, Emitter<ThemeState> emit) async {

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(
      "currentThemeKey",
      event.isDark ? AppStrings.themeDark : AppStrings.themeLight,
    );

    emit(ThemeState(
        themeData: event.isDark ? darkTheme : appTheme,
        isDark: event.isDark));
  }
}
