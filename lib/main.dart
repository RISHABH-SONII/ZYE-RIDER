import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/localization/bloc/language_bloc.dart';
import 'package:zye_rides/core/localization/bloc/language_event.dart';
import 'package:zye_rides/core/localization/bloc/language_state.dart';
import 'package:zye_rides/core/services/mqtt_service.dart';
import 'package:zye_rides/core/theme/bloc/theme_bloc.dart';
import 'package:zye_rides/core/theme/bloc/theme_event.dart';
import 'package:zye_rides/core/theme/bloc/theme_state.dart';
import 'package:zye_rides/core/utils/map_utils.dart';
import 'package:zye_rides/features/account/presentation/bloc/map_screen_bloc.dart';
import 'package:zye_rides/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:zye_rides/features/driver_partner_profile/presentation/bloc/profile_bloc.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MapUtils.getMarkerPic();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitDown, DeviceOrientation.portraitUp]);
  runApp(Phoenix(child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LanguageBloc()..add(LoadLanguage())),
        BlocProvider(create: (_) => ThemeBloc()..add(LoadTheme())),
        BlocProvider(create: (_) => AuthBloc()),
        BlocProvider(
          create: (_) => ProfileBloc(),
        ),
        BlocProvider(
          create: (_) => MapScreenBloc(mqttService: MqttService()),
        ),
      ],
      child: const MyAppEntrance(),
    );
  }
}

class MyAppEntrance extends StatelessWidget {
  const MyAppEntrance({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (_, themeState) {
        return BlocBuilder<LanguageBloc, LanguageState>(
          builder: (_, langState) {
            return MaterialApp.router(
              routerConfig: appRouter,
              theme: themeState.themeData,
              darkTheme: themeState.themeData,
              themeMode: ThemeMode.light,
              locale: langState.locale,
              supportedLocales: const [
                Locale('en'),
                Locale('kn'),
                Locale('ta'),
                Locale('bn'),
                Locale('hi'),
              ],
              localizationsDelegates: const [
                AppLocalizationsDelegate(),
                ...GlobalMaterialLocalizations.delegates,
                GlobalWidgetsLocalizations.delegate,
              ],
              debugShowCheckedModeBanner: false,
            );
          },
        );
      },
    );
  }

// @override
// Widget build(BuildContext context) {
//   return BlocBuilder<ThemeCubit, ThemeData>(
//     builder: (_, theme) {
//       return BlocBuilder<LanguageCubit, Locale>(
//         builder: (_, locale) {
//           return MaterialApp(
//             localizationsDelegates: const [
//               AppLocalizationsDelegate(),
//               ...GlobalMaterialLocalizations.delegates,
//               GlobalWidgetsLocalizations.delegate,
//             ],
//             supportedLocales: const [
//               Locale('en'),
//               Locale('kn'),
//               Locale('ta'),
//               Locale('bn'),
//               Locale('hi'),
//             ],
//             locale: locale,
//             theme: theme,
//             darkTheme: theme, // Force same theme for dark mode
//             themeMode: ThemeMode.light, // Force light mode
//             home: const Settings(),
//             routes: PageRoutes().routes(),
//           );
//         },
//       );
//     },
//   );
// }
}
