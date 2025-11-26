// import 'dart:async';

// import 'package:animation_wrappers/animation_wrappers.dart';
// import 'package:zye_rides/Account/UI/account_page.dart';
// import 'package:zye_rides/Components/bottom_bar.dart';
// import 'package:zye_rides/Locale/locales.dart';
// import 'package:zye_rides/OrderMap/UI/slide_up_panel.dart';
// import 'package:zye_rides/OrderMapBloc/order_map_bloc.dart';
// import 'package:zye_rides/OrderMapBloc/order_map_state.dart';
// import 'package:zye_rides/Routes/app_routes.dart';
// import 'package:zye_rides/Themes/colors.dart';
// import 'package:zye_rides/map_utils.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart'; // Import geolocator

// class OnWayPage extends StatelessWidget {
//   const OnWayPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider<OrderMapBloc>(
//       create: (context) => OrderMapBloc()..loadMap(),
//       child: const OnWayBody(),
//     );
//   }
// }

// class OnWayBody extends StatefulWidget {
//   const OnWayBody({super.key});

//   @override
//   OnWayBodyState createState() => OnWayBodyState();
// }

// class OnWayBodyState extends State<OnWayBody> {
//   final Completer<GoogleMapController> _mapController = Completer();
//   GoogleMapController? mapStyleController;
//   final Set<Marker> _markers = {};
//   CameraPosition? _initialCameraPosition; // Use this
//   LatLng? _currentLocation;

//   @override
//   void initState() {
//     rootBundle.loadString('images/map_style.txt').then((string) {
//       mapStyle = string;
//     });
//     super.initState();
//     _getCurrentLocation(); // Get user location
//     MapUtils.getMarkerPic();
//   }

//   Future<void> _getCurrentLocation() async {
//     bool serviceEnabled;
//     LocationPermission permission;

//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       return Future.error('Location services are disabled.');
//     }

//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         return Future.error('Location permissions are denied');
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       return Future.error(
//           'Location permissions are permanently denied, we cannot request permissions.');
//     }

//     Position position = await Geolocator.getCurrentPosition();

//     setState(() {
//       _currentLocation = LatLng(position.latitude, position.longitude);
//       _initialCameraPosition = CameraPosition(
//         target: _currentLocation!, // Use user location or default
//         zoom: 14.4746,
//       );
//     });
//   }

//   List<String> itemName = [
//     'Fresh Red Onions',
//     'Fresh Cauliflower',
//     'Fresh Cauliflower',
//   ];

//   bool isOpen = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         drawer: const Account(),
//         appBar: PreferredSize(
//           preferredSize: const Size.fromHeight(80.0),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 12.0),
//             child: AppBar(
//               title: Text(AppLocalizations.of(context)!.onGoingRide!,
//                   style: Theme.of(context)
//                       .textTheme
//                       .headlineMedium!
//                       .copyWith(fontWeight: FontWeight.w500)),
//               actions: <Widget>[
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                       vertical: 8.0, horizontal: 20.0),
//                   child: TextButton.icon(
//                     icon: Icon(
//                       isOpen ? Icons.close : Icons.shopping_basket,
//                       color: kMainColor,
//                       size: 13.0,
//                     ),
//                     label: Text(
//                         isOpen
//                             ? AppLocalizations.of(context)!.close!
//                             : AppLocalizations.of(context)!.orderInfo!,
//                         style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                               fontSize: 11.7,
//                               fontWeight: FontWeight.bold,
//                             )),
//                     onPressed: () {
//                       setState(() {
//                         if (isOpen) {
//                           isOpen = false;
//                         } else {
//                           isOpen = true;
//                         }
//                       });
//                     },
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ),
//         body: FadedSlideAnimation(
//           beginOffset: const Offset(0, 0.3),
//           endOffset: const Offset(0, 0),
//           slideCurve: Curves.linearToEaseOut,
//           child: Stack(
//             children: <Widget>[
//               Column(
//                 children: <Widget>[
//                   Expanded(
//                     child: BlocBuilder<OrderMapBloc, OrderMapState>(
//                         builder: (context, state) {
//                       return GoogleMap(
//                         zoomControlsEnabled: false,
//                         polylines: state.polylines,
//                         mapType: MapType.normal,
//                         initialCameraPosition: _initialCameraPosition!,
//                         markers: _markers,
//                         style: mapStyle,
//                         onMapCreated: (GoogleMapController controller) async {
//                           _mapController.complete(controller);
//                           mapStyleController = controller;
//                           setState(() {
//                             _markers.add(
//                               Marker(
//                                 markerId: const MarkerId('mark1'),
//                                 position: const LatLng(
//                                     37.42796133580664, -122.085749655962),
//                                 icon: markerss.first,
//                               ),
//                             );
//                             _markers.add(
//                               Marker(
//                                 markerId: const MarkerId('mark2'),
//                                 position: const LatLng(
//                                     37.42496133180663, -122.081743655960),
//                                 icon: markerss[1],
//                               ),
//                             );
//                             // _markers.add(
//                             //   Marker(
//                             //     markerId: MarkerId('mark3'),
//                             //     position:
//                             //         LatLng(37.42196183580660, -122.089743655967),
//                             //     icon: markerss[0],
//                             //   ),
//                             // );
//                           });
//                         },
//                       );
//                     }),
//                   ),
//                   Align(
//                     alignment: Alignment.bottomCenter,
//                     child: Column(
//                       children: <Widget>[
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 16.3),
//                           child: Row(
//                             children: <Widget>[
//                               Padding(
//                                 padding: const EdgeInsets.only(
//                                     right:
//                                         12.0), // Add spacing between the icon and text
//                                 child: Icon(
//                                   Icons.directions_car, // Car icon
//                                   size: 42.3, // Match the original image size
//                                   color: Theme.of(context)
//                                       .primaryColor, // Use the primary color or any other color
//                                 ),
//                               ),
//                               Expanded(
//                                 child: ListTile(
//                                   title: Text(
//                                     AppLocalizations.of(context)!.vegetable!,
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodySmall!
//                                         .copyWith(
//                                             letterSpacing: 0.07,
//                                             fontWeight: FontWeight.bold),
//                                   ),
//                                   subtitle: Row(
//                                     children: <Widget>[
//                                       Text(
//                                         '16.5 km ',
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .titleLarge!
//                                             .copyWith(
//                                                 fontSize: 11.7,
//                                                 letterSpacing: 0.06,
//                                                 color: kMainColor,
//                                                 fontWeight: FontWeight.bold),
//                                       ),
//                                       Text(
//                                         '(20 min)',
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .titleLarge!
//                                             .copyWith(
//                                                 fontSize: 11.7,
//                                                 letterSpacing: 0.06,
//                                                 color: const Color(0xffc1c1c1)),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               TextButton(
//                                 onPressed: () {
//                                   /*....*/
//                                 },
//                                 child: Row(
//                                   children: <Widget>[
//                                     Icon(
//                                       Icons.navigation,
//                                       color: kMainColor,
//                                       size: 14.0,
//                                     ),
//                                     const SizedBox(
//                                       width: 8.0,
//                                     ),
//                                     Text(
//                                       AppLocalizations.of(context)!.direction!,
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .bodySmall!
//                                           .copyWith(
//                                               color: kMainColor,
//                                               fontWeight: FontWeight.bold,
//                                               fontSize: 11.7,
//                                               letterSpacing: 0.06),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Divider(
//                           color: kCardBackgroundColor,
//                           thickness: 1.0,
//                         ),
//                         Row(
//                           children: <Widget>[
//                             Padding(
//                                 padding: const EdgeInsets.only(
//                                     left: 28.0,
//                                     bottom: 6.0,
//                                     top: 6.0,
//                                     right: 10.0),
//                                 child: Icon(
//                                   Icons.location_on,
//                                   size: 14.0,
//                                   color: kMainColor,
//                                 )),
//                             Expanded(
//                               flex: 5,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: <Widget>[
//                                   Text(
//                                     AppLocalizations.of(context)!.store!,
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodySmall!
//                                         .copyWith(
//                                             letterSpacing: 0.05,
//                                             fontWeight: FontWeight.bold),
//                                   ),
//                                   const SizedBox(
//                                     height: 5.0,
//                                   ),
//                                   Text(
//                                     'Kanakapura Main Rd,VISL Layout',
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodySmall!
//                                         .copyWith(
//                                             fontSize: 11.0,
//                                             letterSpacing: 0.05),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const Spacer(),
//                             Padding(
//                               padding:
//                                   const EdgeInsets.symmetric(horizontal: 4.0),
//                               child: FittedBox(
//                                 fit: BoxFit.fill,
//                                 child: Row(
//                                   children: <Widget>[
//                                     IconButton(
//                                       icon: Icon(
//                                         Icons.message,
//                                         color: kMainColor,
//                                         size: 14.0,
//                                       ),
//                                       onPressed: () {
//                                         Navigator.pushNamed(
//                                             context, PageRoutes.chatPage);
//                                       },
//                                     ),
//                                     IconButton(
//                                       icon: Icon(
//                                         Icons.phone,
//                                         color: kMainColor,
//                                         size: 14.0,
//                                       ),
//                                       onPressed: () {
//                                         /*..........*/
//                                       },
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 5.0,
//                         ),
//                         Row(
//                           children: <Widget>[
//                             Padding(
//                                 padding: const EdgeInsets.only(
//                                     left: 28.0,
//                                     bottom: 12.0,
//                                     top: 12.0,
//                                     right: 10.0),
//                                 child: Icon(
//                                   Icons.navigation,
//                                   size: 14.0,
//                                   color: kMainColor,
//                                 )),
//                             Expanded(
//                               flex: 5,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: <Widget>[
//                                   Text(
//                                     'M G Road metro',
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodySmall!
//                                         .copyWith(
//                                             letterSpacing: 0.05,
//                                             fontWeight: FontWeight.bold),
//                                   ),
//                                   const SizedBox(
//                                     height: 5.0,
//                                   ),
//                                   Text(
//                                     'MG Road, Shivajinagar, Bengaluru',
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodySmall!
//                                         .copyWith(
//                                             fontSize: 11.0,
//                                             letterSpacing: 0.05),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const Spacer(),
//                             Padding(
//                               padding:
//                                   const EdgeInsets.symmetric(horizontal: 4.0),
//                               child: FittedBox(
//                                 fit: BoxFit.fill,
//                                 child: Row(
//                                   children: <Widget>[
//                                     IconButton(
//                                       icon: Icon(
//                                         Icons.message,
//                                         color: kMainColor,
//                                         size: 14.0,
//                                       ),
//                                       onPressed: () {
//                                         Navigator.pushNamed(
//                                             context, PageRoutes.chatPage);
//                                       },
//                                     ),
//                                     IconButton(
//                                       icon: Icon(
//                                         Icons.phone,
//                                         color: kMainColor,
//                                         size: 14.0,
//                                       ),
//                                       onPressed: () {
//                                         /*...........*/
//                                       },
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 10.0,
//                         ),
//                         BottomBar(
//                             text: AppLocalizations.of(context)!.markDelivered,
//                             onTap: () => Navigator.popAndPushNamed(
//                                 context, PageRoutes.deliverySuccessful)),
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//               isOpen ? OrderInfoContainer(itemName) : const SizedBox.shrink(),
//             ],
//           ),
//         ));
//   }
// }
import 'dart:async';

import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/features/account/presentation/screens/account_page.dart';
import 'package:zye_rides/features/order_map/presentation/bloc/order_map_bloc.dart';
import 'package:zye_rides/features/order_map/presentation/bloc/order_map_state.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/utils/map_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

// Enhanced color theme based on existing kMainColor
final Color kAccentColor = kMainColor; // Keep main accent color
const Color kSecondaryColor = Color(0xFF0a90a9); // Complementary teal
const Color kBackgroundLight = Color(0xFFF8F9FA); // Light background
const Color kCardColor = Colors.white; // For card backgrounds
const Color kTextPrimary = Color(0xFF212121); // Primary text
const Color kTextSecondary = Color(0xFF757575); // Secondary text
const Color kDividerColor = Color(0xFFEEEEEE); // Divider color

class OnWayPage extends StatelessWidget {
  const OnWayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrderMapBloc>(
      create: (context) => OrderMapBloc()..loadMap(),
      child: const OnWayBody(),
    );
  }
}

class OnWayBody extends StatefulWidget {
  const OnWayBody({super.key});

  @override
  OnWayBodyState createState() => OnWayBodyState();
}

class OnWayBodyState extends State<OnWayBody> {
  final Completer<GoogleMapController> _mapController = Completer();
  GoogleMapController? mapStyleController;
  final Set<Marker> _markers = {};
  CameraPosition? _initialCameraPosition;
  LatLng? _currentLocation;

  @override
  void initState() {
    rootBundle.loadString('images/map_style.txt').then((string) {
      mapStyle = string;
    });
    super.initState();
    _getCurrentLocation();
    MapUtils.getMarkerPic();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied.');
    }

    Position position = await Geolocator.getCurrentPosition();

    setState(() {
      _currentLocation = LatLng(position.latitude, position.longitude);
      _initialCameraPosition = CameraPosition(
        target: _currentLocation!,
        zoom: 14.4746,
      );
    });
  }

  List<String> itemName = [
    'Fresh Red Onions',
    'Fresh Cauliflower',
    'Fresh Cauliflower',
  ];

  bool isOpen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      drawer: const Account(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70.0),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.5,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
          ),
          title: Text(
            AppLocalizations.of(context)!.onGoingRide!,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  color: kTextPrimary,
                  fontWeight: FontWeight.w600,
                ),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.menu, color: kAccentColor, size: 28),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
          actions: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    isOpen = !isOpen;
                  });
                },
                icon: Icon(
                  isOpen ? Icons.close : Icons.shopping_basket,
                  color: Colors.white,
                  size: 16.0,
                ),
                label: Text(
                  isOpen
                      ? AppLocalizations.of(context)!.close!
                      : AppLocalizations.of(context)!.orderInfo!,
                  style: const TextStyle(
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kAccentColor,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      body: FadedSlideAnimation(
        beginOffset: const Offset(0, 0.3),
        endOffset: const Offset(0, 0),
        slideCurve: Curves.linearToEaseOut,
        child: Stack(
          children: <Widget>[
            Column(
              children: <Widget>[
                Expanded(
                  child: BlocBuilder<OrderMapBloc, OrderMapState>(
                    builder: (context, state) {
                      return _initialCameraPosition == null
                          ? Center(
                              child: CircularProgressIndicator(
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(kAccentColor),
                              ),
                            )
                          : ClipRRect(
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(20),
                                bottomRight: Radius.circular(20),
                              ),
                              child: GoogleMap(
                                zoomControlsEnabled: false,
                                polylines: state.polylines,
                                mapType: MapType.normal,
                                initialCameraPosition: _initialCameraPosition!,
                                markers: _markers,
                                style: mapStyle,
                                onMapCreated:
                                    (GoogleMapController controller) async {
                                  _mapController.complete(controller);
                                  mapStyleController = controller;
                                  setState(() {
                                    _markers.add(
                                      Marker(
                                        markerId: const MarkerId('mark1'),
                                        position: const LatLng(
                                            37.42796133580664,
                                            -122.085749655962),
                                        icon: markerss.first,
                                      ),
                                    );
                                    _markers.add(
                                      Marker(
                                        markerId: const MarkerId('mark2'),
                                        position: const LatLng(
                                            37.42496133180663,
                                            -122.081743655960),
                                        icon: markerss[1],
                                      ),
                                    );
                                  });
                                },
                              ),
                            );
                    },
                  ),
                ),
                // Bottom info panel
                Container(
                  decoration: const BoxDecoration(
                    color: kCardColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x15000000),
                        offset: Offset(0, -3),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
                        child: Row(
                          children: <Widget>[
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: kAccentColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.directions_car,
                                size: 30.0,
                                color: kAccentColor,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    AppLocalizations.of(context)!.vegetable!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .copyWith(
                                          color: kTextPrimary,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: <Widget>[
                                      Text(
                                        '16.5 km ',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: kAccentColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        '(20 min)',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: kTextSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: () {
                                // Navigation action
                              },
                              icon: Icon(
                                Icons.navigation,
                                color: kAccentColor,
                                size: 16.0,
                              ),
                              label: Text(
                                AppLocalizations.of(context)!.direction!,
                                style: TextStyle(
                                  color: kAccentColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: kAccentColor),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        color: kDividerColor,
                        thickness: 1.5,
                      ),
                      // Store location
                      _buildLocationItem(
                        context: context,
                        icon: Icons.location_on,
                        iconColor: kAccentColor,
                        title: AppLocalizations.of(context)!.store!,
                        subtitle: 'Kanakapura Main Rd, VISL Layout',
                        onMessageTap: () {
                          context.push("/chat");
                          // Navigator.pushNamed(context, PageRoutes.chatPage);
                        },
                        onCallTap: () {
                          // Call action
                        },
                      ),
                      Divider(
                        color: kDividerColor,
                        thickness: 1.0,
                        indent: 60,
                        endIndent: 20,
                      ),
                      // Destination location
                      _buildLocationItem(
                        context: context,
                        icon: Icons.navigation,
                        iconColor: kSecondaryColor,
                        title: 'M G Road metro',
                        subtitle: 'MG Road, Shivajinagar, Bengaluru',
                        onMessageTap: () {
                          context.push("/chat");
                          // Navigator.pushNamed(context, PageRoutes.chatPage);
                        },
                        onCallTap: () {
                          // Call action
                        },
                      ),
                      const SizedBox(height: 16),
                      // Mark as delivered button
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              context.go("/ride/success");
                            },
                            // onPressed: () => Navigator.popAndPushNamed(
                            //     context, PageRoutes.deliverySuccessful),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kAccentColor,
                              foregroundColor: Colors.white,
                              elevation: 2,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              AppLocalizations.of(context)!.markDelivered!,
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
                )
              ],
            ),
            // Order info panel
            if (isOpen) _buildEnhancedOrderInfoContainer(itemName),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationItem({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onMessageTap,
    required VoidCallback onCallTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 20.0,
              color: iconColor,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: kTextPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13.0,
                    color: kTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: <Widget>[
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: kAccentColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.message,
                    color: kAccentColor,
                    size: 16.0,
                  ),
                ),
                onPressed: onMessageTap,
              ),
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: kAccentColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.phone,
                    color: kAccentColor,
                    size: 16.0,
                  ),
                ),
                onPressed: onCallTap,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedOrderInfoContainer(List<String> itemName) {
    return Positioned(
      top: 80,
      left: 16,
      right: 16,
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.shopping_bag,
                        color: kAccentColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Order Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kTextPrimary,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 16,
                        color: Colors.grey,
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        isOpen = false;
                      });
                    },
                  ),
                ],
              ),
              const Divider(height: 24),
              ...itemName.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: item.contains('Onion')
                                  ? Colors.redAccent.withOpacity(0.1)
                                  : kSecondaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.shopping_basket,
                              color: item.contains('Onion')
                                  ? Colors.redAccent
                                  : kSecondaryColor,
                              size: 16,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: kTextPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.contains('Onion') ? '1 kg' : '500 g',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: kTextSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            item.contains('Onion') ? '₹40.00' : '₹35.00',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: kAccentColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: kAccentColor.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Amount',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: kTextPrimary,
                      ),
                    ),
                    Text(
                      '₹110.00',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: kAccentColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
