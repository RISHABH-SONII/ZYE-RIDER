import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/features/auth/presentation/screens/splash.dart';

// -------------------------
// APP SCREENS
// -------------------------
import 'package:zye_rides/features/settings/presentation/screens/settings_page.dart';
import 'package:zye_rides/features/account/presentation/screens/account_page.dart';
import 'package:zye_rides/features/support/presentation/screens/support_page.dart';
import 'package:zye_rides/features/about_us/presentation/screens/about_us_page.dart';
import 'package:zye_rides/features/term_and_condition/presentation/screens/tnc_page.dart';
import 'package:zye_rides/features/chat/presentation/screens/chat_page.dart';
import 'package:zye_rides/features/wallet/presentation/screens/wallet_page.dart';
import 'package:zye_rides/features/drives/presentation/screens/drives_page.dart';
import 'package:zye_rides/features/insights/presentation/screens/insight_page.dart';
import 'package:zye_rides/features/driver_partner_profile/presentation/screens/driver_profile_page.dart';
import 'package:zye_rides/features/add_to_bank/presentation/screens/addtobank_page.dart';

// -------------------------
// ORDER / RIDES
// -------------------------
import 'package:zye_rides/features/order_map/presentation/screens/new_ride_page.dart';
import 'package:zye_rides/features/order_map/presentation/screens/accepted.dart';
import 'package:zye_rides/features/order_map/presentation/screens/onway.dart';
import 'package:zye_rides/features/order_map/presentation/screens/drive_successful.dart';
import 'package:zye_rides/features/order_map/presentation/screens/view_details.dart';

// -------------------------
// LOGIN FLOW SCREENS
// -------------------------
import 'package:zye_rides/features/auth/presentation/screens/contact_number_screen.dart';
import 'package:zye_rides/features/auth/presentation/screens/social_login.dart';
import 'package:zye_rides/features/auth/presentation/screens/contact_details_screen.dart';
import 'package:zye_rides/features/auth/presentation/screens/otp_screen.dart';

import '../helpers/shared_pref_helper/shared_pref_helper.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: "/splash",
  routes: [
    // ---------------------------------------------------
    // LOGIN FLOW (nested)
    // ---------------------------------------------------
    GoRoute(
      path: "/login",
      builder: (_, __) => const ContactNumberScreen(),
      routes: [
        GoRoute(
          path: "social",
          builder: (_, __) => const SocialLogIn(),
        ),
        GoRoute(
          path: "registration",
          builder: (context, state) {
            final data = state.extra as Map<String, dynamic>;
            return ContactDetailsScreen(mobileNo: data["mobile"] ?? "");
          },
        ),
        GoRoute(
          path: "otp",
          builder: (context, state) {
            final data = state.extra as Map<String, dynamic>;
            return OtpScreen(
              phone: data["mobile"] ?? "",
            );
          },
        ),
      ],
    ),

    // ---------------------------------------------------
    // MAIN PAGES
    // ---------------------------------------------------
    GoRoute(
      path: "/splash",
      builder: (_, __) => const SplashScreen(),
    ),
    GoRoute(
      path: "/settings",
      builder: (_, __) => const Settings(),
    ),
    GoRoute(
      path: "/account",
      builder: (context, state) {
        final data = (state.extra as Map<String, dynamic>?) ?? {};
        return FutureBuilder<String?>(
          future: SharedPrefHelper.getUserMobile(), // returns Future<String?>
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            final phone = data["mobile"] ?? snapshot.data ?? "";

            return AccountPageState(phone: phone);
          },
        );
      },
    ),

    GoRoute(
      path: "/support",
      builder: (_, __) => const SupportPage(),
    ),
    GoRoute(
      path: "/about",
      builder: (_, __) => const AboutUsPage(),
    ),
    GoRoute(
      path: "/tnc",
      builder: (_, __) => const TncPage(),
    ),
    GoRoute(
      path: "/chat",
      builder: (_, __) => const ChatPage(),
    ),
    GoRoute(
      path: "/wallet",
      builder: (_, __) => const WalletPage(),
    ),
    GoRoute(
      path: "/drives",
      builder: (_, __) => const DrivesPage(),
    ),
    GoRoute(
      path: "/insights",
      builder: (_, __) => const InsightPage(),
    ),
    GoRoute(
      path: "/profile",
      builder: (_, __) => const DriverProfilePage(),
    ),
    GoRoute(
      path: "/bank/add",
      builder: (_, __) => const AddToBank(),
    ),

    // ---------------------------------------------------
    // ORDER / RIDE ROUTES
    // ---------------------------------------------------
    GoRoute(
      path: "/ride/new",
      builder: (_, __) => const NewRidePage(),
    ),
    GoRoute(
      path: "/ride/accepted",
      builder: (_, __) => const AcceptedPage(),
    ),
    GoRoute(
      path: "/ride/onway",
      builder: (_, __) => const OnWayPage(),
    ),
    GoRoute(
      path: "/ride/success",
      builder: (_, __) => const DeliverySuccessful(),
    ),
    GoRoute(
      path: "/ride/details",
      builder: (_, __) => const ViewOrderDetailsPage(),
    ),
  ],
);

// import 'package:zye_rides/features/about_us/presentation/screens/about_us_page.dart';
// import 'package:zye_rides/features/add_to_bank/presentation/screens/addtobank_page.dart';
// import 'package:zye_rides/features/drives/presentation/screens/drives_page.dart';
// import 'package:zye_rides/features/insights/presentation/screens/insight_page.dart';
// import 'package:zye_rides/features/settings/presentation/screens/settings_page.dart';
// import 'package:zye_rides/features/support/presentation/screens/support_page.dart';
// import 'package:zye_rides/features/term_and_condition/presentation/screens/tnc_page.dart';
// import 'package:zye_rides/features/wallet/presentation/screens/wallet_page.dart';
// import 'package:zye_rides/features/account/presentation/screens/account_page.dart';
// import 'package:zye_rides/features/auth/presentation/service/login_navigator.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:zye_rides/features/chat/presentation/screens/chat_page.dart';
// import 'package:zye_rides/features/driver_partner_profile/presentation/screens/driver_profile_page.dart';
// import 'package:zye_rides/features/order_map/presentation/screens/accepted.dart';
// import 'package:zye_rides/features/order_map/presentation/screens/drive_successful.dart';
// import 'package:zye_rides/features/order_map/presentation/screens/new_ride_page.dart';
// import 'package:zye_rides/features/order_map/presentation/screens/onway.dart';
// import 'package:zye_rides/features/order_map/presentation/screens/view_details.dart';
//
// class PageRoutes {
//   static const String accountPage = 'account_page';
//   static const String tncPage = 'tnc_page';
//   static const String aboutUsPage = 'about_us_page';
//   static const String supportPage = 'support_page';
//   static const String loginNavigator = 'login_navigator';
//   static const String chatPage = 'chat_page';
//   static const String deliverySuccessful = 'delivery_successful';
//   static const String insightPage = 'insight_page';
//   static const String drivesPage = 'drives_page';
//   static const String walletPage = 'wallet_page';
//   static const String addToBank = 'addtobank_page';
//   static const String editProfile = 'driver_profile_page';
//   static const String newRidePage = 'new_ride_page';
//   static const String acceptedPage = 'accepted_page';
//   static const String onWayPage = 'on_way_page';
//   static const String setting = 'settings_page';
//   static const String viewdetail = 'view_detail';
//
//   Map<String, WidgetBuilder> routes() {
//     return {
//       accountPage: (context) => const AccountPageState(),
//       tncPage: (context) => const TncPage(),
//       aboutUsPage: (context) => const AboutUsPage(),
//       supportPage: (context) => const SupportPage(),
//       loginNavigator: (context) => const LoginNavigator(),
//       chatPage: (context) => const ChatPage(),
//       deliverySuccessful: (context) => const DeliverySuccessful(),
//       insightPage: (context) => const InsightPage(),
//       drivesPage: (context) => const DrivesPage(),
//       walletPage: (context) => const WalletPage(),
//       addToBank: (context) => const AddToBank(),
//       editProfile: (context) => const DriverProfilePage(),
//       newRidePage: (context) => const NewRidePage(),
//       acceptedPage: (context) => const AcceptedPage(),
//       onWayPage: (context) => const OnWayPage(),
//       setting: (context) => const Settings(),
//       viewdetail: (context) => const ViewOrderDetailsPage(),
//     };
//   }
// }
