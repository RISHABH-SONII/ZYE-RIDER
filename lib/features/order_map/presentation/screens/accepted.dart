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
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart'; // Import geolocator

// import '../../map_utils.dart';

// class AcceptedPage extends StatelessWidget {
//   const AcceptedPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider<OrderMapBloc>(
//       create: (context) => OrderMapBloc()..loadMap(),
//       child: const AcceptedBody(),
//     );
//   }
// }

// class AcceptedBody extends StatefulWidget {
//   const AcceptedBody({super.key});

//   @override
//   AcceptedBodyState createState() => AcceptedBodyState();
// }

// class AcceptedBodyState extends State<AcceptedBody> {
//   final Completer<GoogleMapController> _mapController = Completer();
//   late GoogleMapController? mapStyleController;
//   final Set<Marker> _markers = {};
//   CameraPosition? _initialCameraPosition; // Use this
//   LatLng? _currentLocation;

//   final ValueNotifier<bool> isOtpValid = ValueNotifier<bool>(true);

//   @override
//   void dispose() {
//     isOtpValid.dispose(); // Dispose of ValueNotifier to avoid memory leaks
//     super.dispose();
//   }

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

//   bool isOpen = false;

//   void _showOtpVerificationDialog(BuildContext context) {
//     TextEditingController otpController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return Dialog(
//           shape: RoundedRectangleBorder(
//             borderRadius:
//                 BorderRadius.circular(8.0), // Rounded edges for the dialog
//           ),
//           child: Container(
//             constraints: const BoxConstraints(
//               maxWidth: 400, // Maximum width for the dialog
//               maxHeight: 300, // Maximum height for the dialog
//             ),
//             decoration: BoxDecoration(
//               border: Border.all(
//                   color: Theme.of(context).primaryColor,
//                   width: 3.0), // Thin teal border
//               borderRadius:
//                   BorderRadius.circular(8.0), // Rounded edges for the border
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(16.0), // Inner padding
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     'OTP Verification',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 16),
//                   const Text('Enter the OTP sent to customer mobile number'),
//                   const SizedBox(height: 10),
//                   ValueListenableBuilder<bool>(
//                     valueListenable: isOtpValid,
//                     builder: (context, valid, child) {
//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment
//                             .start, // Align error text to the start
//                         children: [
//                           TextField(
//                             controller: otpController,
//                             keyboardType: TextInputType.number,
//                             decoration: InputDecoration(
//                               labelText: 'OTP',
//                               border: OutlineInputBorder(
//                                 borderSide: BorderSide(
//                                   color: valid
//                                       ? Colors.grey
//                                       : Colors
//                                           .red, // Red border for invalid OTP
//                                 ),
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderSide: BorderSide(
//                                   color: valid
//                                       ? Theme.of(context).primaryColor
//                                       : Colors.red, // Red when focused
//                                   width: 2.0,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           if (!valid)
//                             const Padding(
//                               padding: EdgeInsets.only(
//                                   top: 8.0), // Space above the error text
//                               child: Text(
//                                 'Invalid OTP. Please try again.',
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: Colors.red,
//                                 ),
//                               ),
//                             ),
//                         ],
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       TextButton(
//                         onPressed: () => Navigator.pop(context), // Close dialog
//                         child: const Text('Cancel'),
//                       ),
//                       ElevatedButton(
//                         onPressed: () {
//                           // Dummy OTP validation
//                           if (otpController.text == '1234') {
//                             Navigator.pop(context); // Close dialog
//                             // Proceed with the navigation flow
//                             Navigator.popAndPushNamed(
//                                 context, PageRoutes.onWayPage);
//                           } else {
//                             // Update the validation state
//                             isOtpValid.value = false;
//                           }
//                         },
//                         child: const Text('Verify'),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     List<String?> itemName = [
//       AppLocalizations.of(context)!.onion,
//       AppLocalizations.of(context)!.cauliflower,
//       AppLocalizations.of(context)!.tomatoes,
//     ];
//     return Scaffold(
//       drawer: const Account(),
//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(80.0),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 12.0),
//           child: AppBar(
//             title: Text(AppLocalizations.of(context)!.onGoingRide!,
//                 style: Theme.of(context)
//                     .textTheme
//                     .headlineMedium!
//                     .copyWith(fontWeight: FontWeight.w500)),
//             actions: <Widget>[
//               Padding(
//                 padding:
//                     const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20.0),
//                 child: TextButton.icon(
//                   icon: Icon(
//                     isOpen ? Icons.close : Icons.shopping_basket,
//                     color: kMainColor,
//                     size: 13.0,
//                   ),
//                   label: Text(
//                       isOpen
//                           ? AppLocalizations.of(context)!.close!
//                           : AppLocalizations.of(context)!.orderInfo!,
//                       style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                             fontSize: 11.7,
//                             fontWeight: FontWeight.bold,
//                           )),
//                   onPressed: () {
//                     setState(() {
//                       if (isOpen) {
//                         isOpen = false;
//                       } else {
//                         isOpen = true;
//                       }
//                     });
//                   },
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//       body: FadedSlideAnimation(
//         beginOffset: const Offset(0, 0.3),
//         endOffset: const Offset(0, 0),
//         slideCurve: Curves.linearToEaseOut,
//         child: Stack(
//           children: <Widget>[
//             Column(
//               children: <Widget>[
//                 Expanded(
//                   child: BlocBuilder<OrderMapBloc, OrderMapState>(
//                       builder: (context, state) {
//                     return GoogleMap(
//                       zoomControlsEnabled: false,
//                       polylines: state.polylines,
//                       mapType: MapType.normal,
//                       initialCameraPosition: _initialCameraPosition!,
//                       markers: _markers,
//                       style: mapStyle,
//                       onMapCreated: (GoogleMapController controller) async {
//                         _mapController.complete(controller);
//                         mapStyleController = controller;
//                         setState(() {
//                           _markers.add(
//                             Marker(
//                               markerId: const MarkerId('mark1'),
//                               position: const LatLng(
//                                   37.42796133580664, -122.085749655962),
//                               icon: markerss.first,
//                             ),
//                           );
//                           _markers.add(
//                             Marker(
//                               markerId: const MarkerId('mark2'),
//                               position: const LatLng(
//                                   37.42496133180663, -122.081743655960),
//                               icon: markerss[1],
//                             ),
//                           );
//                           // _markers.add(
//                           //   Marker(
//                           //     markerId: MarkerId('mark3'),
//                           //     position:
//                           //         LatLng(37.42196183580660, -122.089743655967),
//                           //     icon: markerss[0],
//                           //   ),
//                           // );
//                         });
//                       },
//                     );
//                   }),
//                 ),
//                 Align(
//                   alignment: Alignment.bottomRight,
//                   child: Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: ElevatedButton(
//                       onPressed: () => _showOtpVerificationDialog(context),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Theme.of(context)
//                             .primaryColor, // Set background to primary color
//                         foregroundColor:
//                             Colors.white, // Set text color to white
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8.0)),
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 16.0, vertical: 10.0),
//                       ),
//                       child: const Text('Verify OTP'),
//                     ),
//                   ),
//                 ),
//                 Align(
//                   alignment: Alignment.bottomCenter,
//                   child: Column(
//                     children: <Widget>[
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16.3),
//                         child: Row(
//                           children: <Widget>[
//                             Padding(
//                               padding: const EdgeInsets.only(
//                                   right:
//                                       12.0), // Add spacing between the icon and text
//                               child: Icon(
//                                 Icons.directions_car, // Car icon
//                                 size: 42.3, // Match the original image size
//                                 color: Theme.of(context)
//                                     .primaryColor, // Use the primary color or any other color
//                               ),
//                             ),
//                             Expanded(
//                               child: ListTile(
//                                 title: Text(
//                                   AppLocalizations.of(context)!.vegetable!,
//                                   style: Theme.of(context)
//                                       .textTheme
//                                       .bodySmall!
//                                       .copyWith(
//                                           letterSpacing: 0.07,
//                                           fontWeight: FontWeight.bold),
//                                 ),
//                                 subtitle: Row(
//                                   children: <Widget>[
//                                     Text(
//                                       '16.5 km ',
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .titleLarge!
//                                           .copyWith(
//                                               fontSize: 11.7,
//                                               letterSpacing: 0.06,
//                                               color: kMainColor,
//                                               fontWeight: FontWeight.bold),
//                                     ),
//                                     Text(
//                                       '(20 min)',
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .titleLarge!
//                                           .copyWith(
//                                               fontSize: 11.7,
//                                               letterSpacing: 0.06,
//                                               color: const Color(0xffc1c1c1)),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             TextButton(
//                               onPressed: () {
//                                 /*...*/
//                               },
//                               child: Row(
//                                 children: <Widget>[
//                                   Icon(
//                                     Icons.navigation,
//                                     color: kMainColor,
//                                     size: 14.0,
//                                   ),
//                                   const SizedBox(
//                                     width: 8.0,
//                                   ),
//                                   Text(
//                                     AppLocalizations.of(context)!.direction!,
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodySmall!
//                                         .copyWith(
//                                             color: kMainColor,
//                                             fontWeight: FontWeight.bold,
//                                             fontSize: 11.7,
//                                             letterSpacing: 0.06),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Divider(
//                         color: kCardBackgroundColor,
//                         thickness: 1.0,
//                       ),
//                       Row(
//                         children: <Widget>[
//                           Padding(
//                               padding: const EdgeInsets.only(
//                                   left: 28.0,
//                                   bottom: 6.0,
//                                   top: 6.0,
//                                   right: 10.0),
//                               child: Icon(
//                                 Icons.location_on,
//                                 size: 14.0,
//                                 color: kMainColor,
//                               )),
//                           Expanded(
//                             flex: 5,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: <Widget>[
//                                 Text(
//                                   AppLocalizations.of(context)!.store!,
//                                   style: Theme.of(context)
//                                       .textTheme
//                                       .bodySmall!
//                                       .copyWith(
//                                           letterSpacing: 0.05,
//                                           fontWeight: FontWeight.bold),
//                                 ),
//                                 const SizedBox(
//                                   height: 5.0,
//                                 ),
//                                 Text(
//                                   'Kanakapura Main Rd,VISL Layout',
//                                   style: Theme.of(context)
//                                       .textTheme
//                                       .bodySmall!
//                                       .copyWith(
//                                           fontSize: 11.0, letterSpacing: 0.05),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const Spacer(),
//                           Padding(
//                             padding:
//                                 const EdgeInsets.symmetric(horizontal: 4.0),
//                             child: FittedBox(
//                               fit: BoxFit.fill,
//                               child: Row(
//                                 children: <Widget>[
//                                   IconButton(
//                                     icon: Icon(
//                                       Icons.message,
//                                       color: kMainColor,
//                                       size: 14.0,
//                                     ),
//                                     onPressed: () {
//                                       Navigator.pushNamed(
//                                           context, PageRoutes.chatPage);
//                                     },
//                                   ),
//                                   IconButton(
//                                     icon: Icon(
//                                       Icons.phone,
//                                       color: kMainColor,
//                                       size: 14.0,
//                                     ),
//                                     onPressed: () {
//                                       /*..........*/
//                                     },
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(
//                         height: 5.0,
//                       ),
//                       Row(
//                         children: <Widget>[
//                           Padding(
//                               padding: const EdgeInsets.only(
//                                   left: 28.0,
//                                   bottom: 12.0,
//                                   top: 12.0,
//                                   right: 10.0),
//                               child: Icon(
//                                 Icons.navigation,
//                                 size: 14.0,
//                                 color: kMainColor,
//                               )),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: <Widget>[
//                               Text(
//                                 'M G Road metro',
//                                 style: Theme.of(context)
//                                     .textTheme
//                                     .bodySmall!
//                                     .copyWith(
//                                         letterSpacing: 0.05,
//                                         fontWeight: FontWeight.bold),
//                               ),
//                               const SizedBox(
//                                 height: 5.0,
//                               ),
//                               Text(
//                                 'MG Road, Shivajinagar, Bengaluru',
//                                 style: Theme.of(context)
//                                     .textTheme
//                                     .bodySmall!
//                                     .copyWith(
//                                         fontSize: 11.0, letterSpacing: 0.05),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       const SizedBox(
//                         height: 10.0,
//                       ),
//                       BottomBar(
//                         text: AppLocalizations.of(context)!.markPicked,
//                         onTap: () => _showOtpVerificationDialog(context),
//                         // onTap: () => Navigator.popAndPushNamed(context, PageRoutes.onWayPage)
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             isOpen ? OrderInfoContainer(itemName) : const SizedBox.shrink(),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';

import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:zye_rides/core/theme/colors.dart';

import 'package:zye_rides/features/account/presentation/screens/account_page.dart';
import 'package:zye_rides/features/order_map/presentation/bloc/order_map_bloc.dart';
import 'package:zye_rides/features/order_map/presentation/bloc/order_map_state.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/features/order_map/presentation/screens/slide_up_panel.dart';
import 'package:zye_rides/core/utils/map_utils.dart';

class AcceptedPage extends StatelessWidget {
  const AcceptedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrderMapBloc>(
      create: (context) => OrderMapBloc()..loadMap(),
      child: const AcceptedBody(),
    );
  }
}

class AcceptedBody extends StatefulWidget {
  const AcceptedBody({super.key});

  @override
  AcceptedBodyState createState() => AcceptedBodyState();
}

class AcceptedBodyState extends State<AcceptedBody>
    with SingleTickerProviderStateMixin {
  final Completer<GoogleMapController> _mapController = Completer();
  GoogleMapController? mapStyleController;
  final Set<Marker> _markers = {};

  CameraPosition _initialCameraPosition = const CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );

  LatLng? _currentLocation;
  bool _isDetailsExpanded = false;
  bool _isOrderInfoVisible = false;

  // OTP verification
  final ValueNotifier<bool> _isOtpValid = ValueNotifier<bool>(true);
  final TextEditingController _otpController = TextEditingController();

  // Animation controller for bottom sheet
  AnimationController? _animationController;
  Animation<double>? _animation;

  // Draggable sheet controller
  DraggableScrollableController _sheetController =
      DraggableScrollableController();
  double _initialSheetSize = 0.15; // Initial size as percentage of screen
  double _maxSheetSize = 0.4; // Maximum allowed size

  @override
  void initState() {
    super.initState();

    // Initialize animation controller immediately
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _animationController!,
      curve: Curves.easeInOut,
    );

    // Load map style
    rootBundle.loadString('images/map_style.txt').then((string) {
      mapStyle = string;
    });

    // Get marker images
    MapUtils.getMarkerPic();

    // Get user's current location
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _isOtpValid.dispose();
    _otpController.dispose();
    _animationController?.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // Location services are disabled
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          // Permissions are denied
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        // Permissions are permanently denied
        return;
      }

      // Get current position
      final position = await Geolocator.getCurrentPosition();

      if (mounted) {
        setState(() {
          _currentLocation = LatLng(position.latitude, position.longitude);
          _initialCameraPosition = CameraPosition(
            target: _currentLocation!,
            zoom: 14.4746,
          );

          // Add markers after getting location
          _updateMarkers();
        });
      }
    } catch (e) {
      debugPrint('Error getting location: $e');
    }
  }

  void _updateMarkers() {
    if (!mounted) return;

    setState(() {
      _markers.clear();

      // Pickup marker (motorbike icon)
      _markers.add(
        Marker(
          markerId: const MarkerId('pickup'),
          position: const LatLng(37.42796133580664, -122.085749655962),
          icon: markerss.first,
        ),
      );

      // Delivery marker (green location pin)
      _markers.add(
        Marker(
          markerId: const MarkerId('delivery'),
          position: const LatLng(37.42496133180663, -122.081743655960),
          icon: markerss[1],
        ),
      );
    });
  }

  void _toggleOrderInfo() {
    setState(() {
      _isOrderInfoVisible = !_isOrderInfoVisible;
    });
  }

  void _showOtpVerificationDialog() {
    _otpController.clear();
    _isOtpValid.value = true;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(15.0),
                  decoration: BoxDecoration(
                    color: kMainColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.verified_user_outlined,
                    color: kMainColor,
                    size: 30.0,
                  ),
                ),
                const SizedBox(height: 16.0),
                const Text(
                  'OTP Verification',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16.0),
                const Text(
                  'Enter the OTP sent to customer mobile number',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.0,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 20.0),
                ValueListenableBuilder<bool>(
                  valueListenable: _isOtpValid,
                  builder: (context, isValid, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: _otpController,
                          keyboardType: TextInputType.number,
                          maxLength: 4,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 18.0,
                            letterSpacing: 10.0,
                            fontWeight: FontWeight.bold,
                          ),
                          decoration: InputDecoration(
                            counterText: '',
                            hintText: '0000',
                            filled: true,
                            fillColor: Colors.grey[100],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: BorderSide(
                                color: isValid ? kMainColor : Colors.red,
                                width: 2.0,
                              ),
                            ),
                          ),
                        ),
                        if (!isValid)
                          const Padding(
                            padding: EdgeInsets.only(top: 8.0),
                            child: Text(
                              'Invalid OTP. Please try again.',
                              style: TextStyle(
                                fontSize: 12.0,
                                color: Colors.red,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24.0),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => context.pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.grey[800],
                          side: BorderSide(color: Colors.grey[300]!),
                          padding: const EdgeInsets.symmetric(vertical: 14.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: Text(
                          AppLocalizations.of(context)?.close ?? 'Cancel',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          // Dummy OTP validation - this would be replaced with real validation
                          if (_otpController.text == '1234') {
                            context.pop();
                            context.go("/ride/onway");
                            // Navigator.pop(context);
                            // Navigator.popAndPushNamed(
                            //     context, PageRoutes.onWayPage);
                          } else {
                            _isOtpValid.value = false;
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kMainColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14.0),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: const Text(
                          'Verify',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Safety check for animation
    if (_animation == null || _animationController == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    List<String?> itemName = [
      AppLocalizations.of(context)?.onion,
      AppLocalizations.of(context)?.cauliflower,
      AppLocalizations.of(context)?.tomatoes,
    ];

    // Get safe area metrics to avoid bottom overflow
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    final double safeAreaBottom = mediaQuery.padding.bottom;
    final screenHeight = mediaQuery.size.height;

    return Scaffold(
      extendBodyBehindAppBar: true, // Important to let map go full screen
      body: FadedSlideAnimation(
        beginOffset: const Offset(0, 0.3),
        endOffset: const Offset(0, 0),
        slideCurve: Curves.easeOutQuad,
        child: Stack(
          children: [
            // Map View - Full screen
            SizedBox.expand(
              child: BlocBuilder<OrderMapBloc, OrderMapState>(
                builder: (context, state) {
                  return GoogleMap(
                    myLocationEnabled: true,
                    myLocationButtonEnabled: false,
                    zoomControlsEnabled: false,
                    mapToolbarEnabled: false,
                    compassEnabled: false,
                    polylines: state.polylines,
                    mapType: MapType.normal,
                    initialCameraPosition: _initialCameraPosition,
                    markers: _markers,
                    style: mapStyle,
                    onMapCreated: (GoogleMapController controller) {
                      _mapController.complete(controller);
                      mapStyleController = controller;
                      _updateMarkers();
                    },
                  );
                },
              ),
            ),

            // Action Buttons - No top bar, just buttons in the corner
            SafeArea(
              bottom: false,
              child: Align(
                alignment: Alignment.topRight,
                child: Container(
                  margin: const EdgeInsets.only(top: 16.0, right: 16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Order Info Button
                      ActionButton(
                        onPressed: _toggleOrderInfo,
                        icon: Icons.shopping_bag_outlined,
                        label: 'Order Info',
                        color: const Color(0xFF005F73), // Teal shade
                      ),

                      const SizedBox(height: 8),

                      // Direction Button
                      ActionButton(
                        onPressed: () {
                          // Navigation action
                        },
                        icon: Icons.navigation,
                        label: 'Direction',
                        color: const Color(0xFF005F73), // Teal shade
                      ),

                      const SizedBox(height: 8),

                      // OTP Button
                      ActionButton(
                        onPressed: _showOtpVerificationDialog,
                        icon: Icons.password_rounded,
                        label: 'Verify OTP',
                        color: const Color(0xFF005F73), // Teal shade
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Menu Button for Drawer - Top left
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: GestureDetector(
                  onTap: () {
                    Scaffold.of(context).openDrawer();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.menu,
                      color: Colors.grey[700],
                      size: 24.0,
                    ),
                  ),
                ),
              ),
            ),

            // My Location Button
            Positioned(
              right: 16.0,
              bottom: screenHeight * _initialSheetSize + 16.0,
              child: FloatingActionButton.small(
                heroTag: 'locationButton',
                backgroundColor: Colors.white,
                elevation: 2.0,
                onPressed: () async {
                  if (_currentLocation != null && mapStyleController != null) {
                    mapStyleController!.animateCamera(
                      CameraUpdate.newCameraPosition(
                        CameraPosition(
                          target: _currentLocation!,
                          zoom: 15.0,
                        ),
                      ),
                    );
                  }
                },
                child: Icon(
                  Icons.my_location_rounded,
                  color: const Color(0xFF005F73),
                  size: 20.0,
                ),
              ),
            ),

            // Draggable Bottom Sheet
            DraggableScrollableSheet(
              initialChildSize: _initialSheetSize,
              minChildSize: _initialSheetSize,
              maxChildSize: _maxSheetSize,
              controller: _sheetController,
              builder: (context, scrollController) {
                return Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16.0)),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x1A000000),
                        blurRadius: 6,
                        offset: Offset(0, -2),
                      ),
                    ],
                  ),
                  child: CustomScrollView(
                    controller: scrollController,
                    slivers: [
                      SliverToBoxAdapter(
                        child: Column(
                          children: [
                            // Handle bar
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 8.0),
                              width: 36.0,
                              height: 4.0,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(2.0),
                              ),
                            ),

                            // Route Info
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                              child: Row(
                                children: [
                                  // Icon
                                  Container(
                                    padding: const EdgeInsets.all(8.0),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE6F3F3),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    child: const Icon(
                                      Icons.directions_bike,
                                      color: Color(0xFF005F73),
                                      size: 18.0,
                                    ),
                                  ),

                                  const SizedBox(width: 12.0),

                                  // Route details
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Thalaghattapura to M G Road',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15.0,
                                            color: Colors.grey[800],
                                          ),
                                        ),
                                        const SizedBox(height: 2.0),
                                        Row(
                                          children: [
                                            Text(
                                              '16.5 km',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 13.0,
                                                color: const Color(0xFF005F73),
                                              ),
                                            ),
                                            const SizedBox(width: 6.0),
                                            Text(
                                              '(20 min)',
                                              style: TextStyle(
                                                fontSize: 13.0,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Expand icon
                                  Icon(
                                    Icons.keyboard_arrow_up,
                                    color: Colors.grey[500],
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),

                            const Divider(height: 1),
                          ],
                        ),
                      ),

                      // Expanded content (only visible when dragged up)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pickup & Delivery',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.0,
                                  color: Colors.grey[800],
                                ),
                              ),
                              const SizedBox(height: 16.0),

                              // Pickup Location
                              LocationItem(
                                icon: Icons.location_on,
                                iconColor: kMainColor,
                                title: AppLocalizations.of(context)?.store ??
                                    'Store',
                                subtitle: 'Kanakapura Main Rd, VISL Layout',
                                actions: Row(
                                  children: [
                                    IconButton(
                                      icon: Icon(
                                        Icons.message,
                                        color: const Color(0xFF005F73),
                                        size: 20.0,
                                      ),
                                      onPressed: () {
                                        context.push("/chat");
                                        // Navigator.pushNamed(
                                        //     context, PageRoutes.chatPage);
                                      },
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                    ),
                                    const SizedBox(width: 16.0),
                                    IconButton(
                                      icon: Icon(
                                        Icons.phone,
                                        color: const Color(0xFF005F73),
                                        size: 20.0,
                                      ),
                                      onPressed: () {
                                        // Make a call
                                      },
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                    ),
                                  ],
                                ),
                              ),

                              // Vertical line between locations
                              Padding(
                                padding: const EdgeInsets.only(left: 12.0),
                                child: Container(
                                  width: 2.0,
                                  height: 30.0,
                                  color: Colors.grey[300],
                                ),
                              ),

                              // Delivery Location
                              LocationItem(
                                icon: Icons.flag,
                                iconColor: const Color(0xFF005F73),
                                title: 'M G Road metro',
                                subtitle: 'MG Road, Shivajinagar, Bengaluru',
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Spacer to ensure button is at bottom
                      SliverFillRemaining(
                        hasScrollBody: false,
                        fillOverscroll: true,
                        child: Container(),
                      ),

                      // Button at bottom
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                              16.0, 8.0, 16.0, 16.0 + safeAreaBottom),
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _showOtpVerificationDialog,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF005F73),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                              child: const Text(
                                'Mark as Picked',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            // Order Info Panel
            if (_isOrderInfoVisible) _buildOrderInfoPanel(itemName),
          ],
        ),
      ),
      drawer: const Account(),
    );
  }

  Widget _buildOrderInfoPanel(List<String?> itemName) {
    return Positioned(
      top: 70.0,
      left: 16.0,
      right: 16.0,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              spreadRadius: 0,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(12.0),
          clipBehavior: Clip.antiAlias,
          child: OrderInfoContainer(itemName),
        ),
      ),
    );
  }
}

// Custom button widget for consistent styling
class ActionButton extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String label;
  final Color color;

  const ActionButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8.0),
      elevation: 2,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: color,
                size: 16.0,
              ),
              const SizedBox(width: 6.0),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LocationItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget? actions;

  const LocationItem({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 16.0,
            ),
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15.0,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13.0,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          if (actions != null) actions!,
        ],
      ),
    );
  }
}
