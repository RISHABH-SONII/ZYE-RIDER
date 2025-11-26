// import 'package:animation_wrappers/animation_wrappers.dart';
// import 'package:zye_rides/Components/bottom_bar.dart';
// import 'package:zye_rides/Locale/locales.dart';
// import 'package:zye_rides/Routes/app_routes.dart';
// import 'package:flutter/material.dart';

// class DeliverySuccessful extends StatelessWidget {
//   const DeliverySuccessful({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: FadedSlideAnimation(
//         beginOffset: const Offset(0, 0.3),
//         endOffset: const Offset(0, 0),
//         slideCurve: Curves.linearToEaseOut,
//         child: Column(
//           children: <Widget>[
//             const Spacer(
//               flex: 1,
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 60.0),
//               child: FadedScaleAnimation(
//                 fadeDuration: const Duration(milliseconds: 400),
//                 scaleDuration: const Duration(milliseconds: 400),
//                 child: Image.asset(
//                   'images/logos/delivery.png',
//                   // height: 236.7,
//                   fit: BoxFit.fitWidth,
//                   width: double.infinity,
//                 ),
//               ),
//             ),
//             Text(
//               AppLocalizations.of(context)!.delivered!,
//               style: Theme.of(context).textTheme.bodyLarge!.copyWith(
//                   fontSize: 20, color: Theme.of(context).secondaryHeaderColor, letterSpacing: 0.1),
//             ),
//             Text(
//               AppLocalizations.of(context)!.thankYou!,
//               textAlign: TextAlign.center,
//               style: Theme.of(context).textTheme.titleSmall!.copyWith(
//                   color: Theme.of(context).secondaryHeaderColor, fontWeight: FontWeight.normal),
//             ),
//             const Spacer(),
//             Padding(
//               padding: const EdgeInsets.only(left: 31.0, right: 31.0),
//               child: Row(
//                 children: <Widget>[
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: <Widget>[
//                       Text(
//                         AppLocalizations.of(context)!.youDrived!,
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(color: const Color(0xff818181)),
//                       ),
//                       const SizedBox(
//                         height: 5.0,
//                       ),
//                       Text(
//                         '20 min (16.5 km)',
//                         style: Theme.of(context)
//                             .textTheme
//                             .headlineMedium!
//                             .copyWith(fontSize: 17, fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(
//                         height: 5.0,
//                       ),
//                       Text(
//                         AppLocalizations.of(context)!.viewOrderInfo!,
//                         style: Theme.of(context).textTheme.headlineMedium!.copyWith(
//                             color: kMainColor, fontWeight: FontWeight.w500, letterSpacing: 0.08),
//                       ),
//                     ],
//                   ),
//                   const Spacer(
//                     flex: 1,
//                   ),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: <Widget>[
//                       Text(
//                         AppLocalizations.of(context)!.yourEarnings!,
//                         style: Theme.of(context)
//                             .textTheme
//                             .bodySmall!
//                             .copyWith(color: const Color(0xff818181)),
//                       ),
//                       const SizedBox(
//                         height: 5.0,
//                       ),
//                       Text(
//                         '₹20.00',
//                         style: Theme.of(context)
//                             .textTheme
//                             .headlineMedium!
//                             .copyWith(fontSize: 17, fontWeight: FontWeight.w500),
//                       ),
//                       const SizedBox(
//                         height: 5.0,
//                       ),
//                       Text(
//                         AppLocalizations.of(context)!.viewEarnings!,
//                         style: Theme.of(context).textTheme.headlineMedium!.copyWith(
//                             color: kMainColor, fontWeight: FontWeight.w500, letterSpacing: 0.08),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             const Spacer(
//               flex: 1,
//             ),
//             BottomBar(
//               text: AppLocalizations.of(context)!.backToHome,
//               onTap: () => Navigator.popAndPushNamed(context, PageRoutes.accountPage),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';

import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/theme/colors.dart';

class DeliverySuccessful extends StatefulWidget {
  const DeliverySuccessful({super.key});

  @override
  State<DeliverySuccessful> createState() => _DeliverySuccessfulState();
}

class _DeliverySuccessfulState extends State<DeliverySuccessful> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    // Initialize confetti controller
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
    // Play confetti animation after a short delay
    Future.delayed(const Duration(milliseconds: 500), () {
      _confettiController.play();
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor =
        const Color(0xFF005F73); // Teal color for brand identity
    final accentColor = kMainColor; // Success color

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Main content
          SafeArea(
            child: FadedSlideAnimation(
              beginOffset: const Offset(0, 0.3),
              endOffset: const Offset(0, 0),
              slideCurve: Curves.easeOutQuad,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    const SizedBox(height: 16),

                    // Back button and page title
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          IconButton(
                            icon:
                                Icon(Icons.arrow_back, color: Colors.grey[800]),
                            onPressed: () => context.pop(),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Delivery Completed',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Confetti anchor point
                    Align(
                      alignment: Alignment.topCenter,
                      child: ConfettiWidget(
                        confettiController: _confettiController,
                        blastDirection: pi / 2, // straight up
                        emissionFrequency: 0.05,
                        numberOfParticles: 20,
                        maxBlastForce: 20,
                        minBlastForce: 10,
                        gravity: 0.1,
                        colors: [
                          kMainColor,
                          Colors.blue,
                          Colors.pink,
                          Colors.orange,
                          Colors.purple
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Success icon
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check_circle,
                        color: accentColor,
                        size: 50,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Success message
                    Text(
                      AppLocalizations.of(context)?.delivered ??
                          'Delivery Successful',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2A2A2A),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      AppLocalizations.of(context)?.thankYou ??
                          'Thank you for delivering with Zye',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Order details card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Destination info
                          Row(
                            children: [
                              Icon(Icons.location_on,
                                  color: primaryColor, size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Thalaghattapura to M G Road',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // Stats row
                          IntrinsicHeight(
                            child: Row(
                              children: [
                                // Distance & Time column
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        AppLocalizations.of(context)
                                                ?.youDrived ??
                                            'Distance & Time',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                          fontWeight: FontWeight.w500,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 6),
                                      // Fixed Row with icons and text
                                      Wrap(
                                        spacing: 4,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          Icon(Icons.directions_bike_outlined,
                                              color: primaryColor, size: 14),
                                          Text(
                                            '16.5 km',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          Container(
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 4),
                                            width: 4,
                                            height: 4,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[400],
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          Icon(Icons.access_time,
                                              color: primaryColor, size: 14),
                                          Text(
                                            '20 min',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                // Vertical divider
                                VerticalDivider(
                                  width: 20,
                                  thickness: 1,
                                  color: Colors.grey[300],
                                ),

                                // Earnings column
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        AppLocalizations.of(context)
                                                ?.yourEarnings ??
                                            'Your Earnings',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                          fontWeight: FontWeight.w500,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.account_balance_wallet,
                                              color: accentColor, size: 14),
                                          const SizedBox(width: 4),
                                          Text(
                                            '₹20.00',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: accentColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Action buttons
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () {
                                    // View order details
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: primaryColor,
                                    side: BorderSide(color: primaryColor),
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: Text(
                                    'View Order',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () {
                                    // View earnings details
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: accentColor,
                                    side: BorderSide(color: accentColor),
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: Text(
                                    'View Earnings',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Rating request - made more compact
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'How was your experience?',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    Text(
                                      'Help us improve our service',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(5, (index) {
                                  return Icon(
                                    Icons.star_border,
                                    color: primaryColor,
                                    size: 20,
                                  );
                                }),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Flexible spacer that won't cause overflow
                    const Spacer(),

                    // Back to home button
                    ElevatedButton(
                      onPressed: () {
                        context.go("/account");
                      },
                      // onPressed: () => Navigator.popAndPushNamed(
                      //     context, PageRoutes.accountPage),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        AppLocalizations.of(context)?.backToHome ??
                            'Back to Home',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
