import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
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
import 'package:zye_rides/core/services/driver_service.dart';
import 'package:zye_rides/core/services/mqtt_service.dart';
import 'package:zye_rides/core/theme/bloc/theme_bloc.dart';
import 'package:zye_rides/core/theme/bloc/theme_event.dart';
import 'package:zye_rides/core/theme/bloc/theme_state.dart';
import 'package:zye_rides/core/utils/map_utils.dart';
import 'package:zye_rides/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:zye_rides/features/driver_partner_profile/presentation/bloc/profile_bloc.dart';
import 'package:zye_rides/features/map_screen/presentation/bloc/map_screen_bloc.dart';

import 'core/helpers/shared_pref_helper.dart';
import 'core/services/local_notification_service.dart';
import 'firebase_options.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await LocalNotificationService.showNotification(message);
  print("🔥 [Background Message Handler]");
  print("Message ID: ${message.messageId}");
  print("Notification title: ${message.notification?.title}");
  print("Notification body: ${message.notification?.body}");
  print("Data payload: ${message.data}");
  print("Full message: $message");
}

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

RemoteMessage? initialMessage;
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  initialMessage = await FirebaseMessaging.instance.getInitialMessage();

  await LocalNotificationService.initialize();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  MapUtils.getMarkerPic();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitDown, DeviceOrientation.portraitUp]);
  runApp(Phoenix(child: const MyApp()));
}

class MyApp extends StatefulWidget {
  final RemoteMessage? initialMessage;
  const MyApp({super.key, this.initialMessage});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Future<void> initFirebaseMessaging(RemoteMessage? message) async {
    NotificationSettings settings = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    print('User granted permission: ${settings.authorizationStatus}');

    final fcmToken = await FirebaseMessaging.instance.getToken();
    print("FCM Token: ///$fcmToken///");

    if (fcmToken != null) {
      await SharedPrefHelper.saveFcmToken(fcmToken);
    }

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('💡 [Foreground FCM Message]');
      print('Message ID: ${message.messageId}');
      print('Notification title: ${message.notification?.title}');
      print('Notification body: ${message.notification?.body}');
      print('Notification image: ${message.notification?.android?.imageUrl}');
      print('Data payload: ${message.data}');
      LocalNotificationService.showNotification(message);
      if (message.data.containsKey("rideId")) {
        print("Adding data to provider ::: ${message.data}");
        RideRequestProvider.addRide(message.data);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('📬 [Notification Clicked from Background]');
      print('Title: ${message.notification?.title}');
      print('Body: ${message.notification?.body}');
      print('Data payload: ${message.data}');
    });
    if (message?.data != null) {
      _handleNotificationNavigation(message!.data);
    }
  }

  void _handleNotificationNavigation(Map<String, dynamic> data) {
    final rideId = data['ride_id'];
    final driverId = data['driver_id'];
    final vehicleType = data['vehicle_type'];
    final otp = data['otp'];
  }

  @override
  void initState() {
    super.initState();
    initFirebaseMessaging(widget.initialMessage);

    // Handle initial message from FCM (when app is killed)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.initialMessage != null) {
        _handleNotificationNavigation(widget.initialMessage!.data);
      }

      LocalNotificationService.processPendingNotification();
    });
  }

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
