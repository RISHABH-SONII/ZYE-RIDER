// import 'package:zye_rides/features/auth/presentation/screens/contact_details_screen.dart';
// import 'package:zye_rides/features/auth/presentation/screens/otp_screen.dart';
// import 'package:zye_rides/features/auth/presentation/screens/social_login.dart';
// import 'package:zye_rides/core/constants/app_routes.dart';
// import 'package:flutter/material.dart';
// import 'package:zye_rides/features/auth/presentation/screens/contact_number_screen.dart';
//
// GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
//
// class LoginRoutes {
//   static const String loginRoot = 'login/';
//   static const String social = 'login/social';
//   static const String registration = 'login/registration';
//   static const String verification = 'login/verification';
//   static const String acc = 'accountPage';
// }
//
// class LoginData {
//   final String phoneNumber;
//   final String name;
//   final String email;
//
//   LoginData(this.phoneNumber, this.name, this.email);
// }
//
// class LoginNavigator extends StatelessWidget {
//   const LoginNavigator({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         var canPop = navigatorKey.currentState!.canPop();
//         if (canPop) {
//           navigatorKey.currentState!.pop();
//         }
//         return !canPop;
//       },
//       child: Navigator(
//         key: navigatorKey,
//         initialRoute: LoginRoutes.loginRoot,
//         onGenerateRoute: (RouteSettings settings) {
//           late WidgetBuilder builder;
//           switch (settings.name) {
//             case LoginRoutes.acc:
//                 Navigator.popAndPushNamed(context, PageRoutes.accountPage);
//                 break;
//             case LoginRoutes.loginRoot:
//               builder = (BuildContext _) => const ContactNumberScreen();
//               break;
//             case LoginRoutes.social:
//               builder = (BuildContext _) => const SocialLogIn();
//               break;
//             case LoginRoutes.registration:
//               builder = (BuildContext _) => const ContactDetailsScreen();
//               break;
//             case LoginRoutes.verification:
//               builder = (BuildContext _) => OtpScreen(
//                     () {
//                       Navigator.popAndPushNamed(context, PageRoutes.accountPage);
//                     },
//                   );
//               break;
//           }
//           return MaterialPageRoute(builder: builder, settings: settings);
//         },
//         onPopPage: (Route<dynamic> route, dynamic result) {
//           return route.didPop(result);
//         },
//       ),
//     );
//   }
// }
