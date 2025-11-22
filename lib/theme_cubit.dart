import 'package:zye_rides/core/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zye_rides/core/themes/style.dart';

class ThemeCubit extends Cubit<ThemeData> {
  bool _isDark = false;

  ThemeCubit() : super(appTheme);

  bool get isDark => _isDark;

  getCurrentTheme() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String currTheme = sharedPreferences.containsKey("currentThemeKey")
        ? sharedPreferences.getString("currentThemeKey")!
        : AppStrings.themeLight;
    setTheme(currTheme == AppStrings.themeDark);
  }

  setTheme(bool isDark) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString(
        "currentThemeKey", isDark ? AppStrings.themeDark : AppStrings.themeLight);
    _isDark = isDark;
    emit(isDark ? darkTheme : appTheme);
  }
}
