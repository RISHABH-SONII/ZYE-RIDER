import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/config/app_config.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/core/theme/style.dart';
import 'package:zye_rides/core/localization/bloc/language_bloc.dart';
import 'package:zye_rides/core/localization/bloc/language_event.dart';
import 'package:zye_rides/core/localization/bloc/language_state.dart';
import 'package:zye_rides/core/localization/cubit/language_cubit.dart';
import 'package:zye_rides/core/theme/bloc/theme_bloc.dart';
import 'package:zye_rides/core/theme/bloc/theme_event.dart';
import 'package:zye_rides/core/theme/cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeList {
  final String? title;
  final String? subtitle;
  final IconData icon;

  ThemeList({this.title, this.subtitle, this.icon = Icons.brightness_medium});
}

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  SettingsState createState() => SettingsState();
}

class SettingsState extends State<Settings> {
  // late LanguageCubit _languageCubit;
  // late ThemeCubit _themeCubit;
  late LanguageBloc _languageBloc;
  late ThemeBloc _themeBloc;
  String? selectedLocal;
  String? selectedTheme;

  @override
  void initState() {
    // _languageCubit = BlocProvider.of<LanguageCubit>(context);
    // _themeCubit = BlocProvider.of<ThemeCubit>(context);
    _languageBloc = context.read<LanguageBloc>();
    _themeBloc = context.read<ThemeBloc>();
    // selectedTheme = _themeCubit.isDark ? 'Dark Mode' : 'Light Mode';
    selectedTheme = _themeBloc.state.isDark ? 'Dark Mode' : 'Light Mode';
    _checkForBuyNow();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final List<ThemeList> themes = <ThemeList>[
      ThemeList(
        title: AppLocalizations.of(context)!.darkMode,
        subtitle: AppLocalizations.of(context)!.darkText,
        icon: Icons.nightlight_round,
      ),
      ThemeList(
        title: AppLocalizations.of(context)!.lightMode,
        subtitle: AppLocalizations.of(context)!.lightText,
        icon: Icons.wb_sunny,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.settings!,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.bodyLarge!.color,
          ),
        ),
      ),
      body: FadedSlideAnimation(
        beginOffset: const Offset(0, 0.3),
        endOffset: const Offset(0, 0),
        slideCurve: Curves.linearToEaseOut,
        child: Stack(
          children: [
            // Main content
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome illustration
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 24, top: 8),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Background gradient
                        Container(
                          height: 160,
                          decoration: BoxDecoration(
                            gradient: kLightGradient,
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        // Content
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Icon(
                                Icons.settings,
                                size: 48,
                                color: kMainColor,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                "Customize Your Experience",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .color,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "Choose your preferred theme and language",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .color,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Display section
                  // _buildSectionHeader(context, AppLocalizations.of(context)!.display!),

                  // Theme options
                  // Container(
                  //   decoration: BoxDecoration(
                  //     color: Theme.of(context).cardColor,
                  //     borderRadius: BorderRadius.circular(12),
                  //   ),
                  //   margin: const EdgeInsets.only(bottom: 24),
                  //   child: BlocBuilder<ThemeCubit, ThemeData>(
                  //     builder: (_, theme) {
                  //       return Column(
                  //         children: [
                  //           for (int i = 0; i < themes.length; i++) ...[
                  //             if (i > 0) Divider(height: 1, color: Colors.grey.withOpacity(0.2)),
                  //             _buildThemeOption(
                  //               context,
                  //               themes[i],
                  //               selectedTheme == themes[i].title,
                  //               (value) {
                  //                 setState(() {
                  //                   selectedTheme = value;
                  //                 });
                  //               },
                  //             ),
                  //           ],
                  //         ],
                  //       );
                  //     },
                  //   ),
                  // ),

                  // Language section
                  _buildSectionHeader(
                      context, AppLocalizations.of(context)!.selectLanguage!),

                  // Language options
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: const EdgeInsets.only(bottom: 16),
                    child: BlocBuilder<LanguageBloc, LanguageState>(
                      builder: (context, langState) {
                        selectedLocal ??= langState.locale.languageCode;
                        return Column(
                          children: [
                            for (int i = 0;
                                i < AppConfig.languagesSupported.length;
                                i++) ...[
                              if (i > 0)
                                Divider(
                                    height: 1,
                                    color: Colors.grey.withOpacity(0.2)),
                              _buildLanguageOption(
                                context,
                                AppConfig.languagesSupported.keys.elementAt(i),
                                AppConfig
                                    .languagesSupported[AppConfig
                                        .languagesSupported.keys
                                        .elementAt(i)]!
                                    .name,
                                selectedLocal ==
                                    AppConfig.languagesSupported.keys
                                        .elementAt(i),
                                (langCode) => setState(
                                    () => selectedLocal = langCode as String),
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Bottom button
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    bool darkTheme = selectedTheme == 'Dark Mode';
                    _themeBloc.add(ToggleTheme(darkTheme));
                    _languageBloc.add(ChangeLanguage(selectedLocal!));
                    // _themeCubit.setTheme(darkTheme);
                    // _languageCubit.setCurrentLanguage(selectedLocal!, true);
                    // Navigator.pushNamed(context, PageRoutes.loginNavigator);
                    context.go("/login");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kMainColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    elevation: 0,
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.continueText ?? "Continue",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: kMainColor,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildThemeOption(
    BuildContext context,
    ThemeList theme,
    bool isSelected,
    Function(String) onChanged,
  ) {
    return InkWell(
      onTap: () => onChanged(theme.title!),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Theme icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected
                    ? kMainColor.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                theme.icon,
                color: isSelected ? kMainColor : Colors.grey[600],
                size: 20,
              ),
            ),
            const SizedBox(width: 16),

            // Theme details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    theme.title!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    theme.subtitle!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Theme.of(context).textTheme.bodySmall!.color,
                    ),
                  ),
                ],
              ),
            ),

            // Selection indicator
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: kMainColor,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    String langCode,
    String langName,
    bool isSelected,
    Function(dynamic) onChanged,
  ) {
    return InkWell(
      onTap: () => onChanged(langCode),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Language code badge
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected
                    ? kMainColor.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  langCode.toUpperCase(),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? kMainColor : Colors.grey[600],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Language name
            Expanded(
              child: Text(
                langName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                ),
              ),
            ),

            // Selection indicator
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: kMainColor,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  void _checkForBuyNow() async {
    // Implementation unchanged
  }
}
