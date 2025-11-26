// import 'dart:async';

// import 'package:animation_wrappers/animation_wrappers.dart';
// import 'package:zye_rides/Account/UI/account_page.dart';
// import 'package:zye_rides/Locale/locales.dart';
// import 'package:zye_rides/OrderMapBloc/order_map_bloc.dart';
// import 'package:zye_rides/OrderMapBloc/order_map_state.dart';
// import 'package:zye_rides/Routes/app_routes.dart';
// import 'package:zye_rides/Themes/colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import '../../map_utils.dart';
// import 'package:geolocator/geolocator.dart'; // Import geolocator

// class NewRidePage extends StatelessWidget {
//   const NewRidePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider<OrderMapBloc>(
//       create: (context) => OrderMapBloc()..loadMap(),
//       child: const NewDeliveryBody(),
//     );
//   }
// }

// class NewDeliveryBody extends StatefulWidget {
//   const NewDeliveryBody({super.key});

//   @override
//   NewDeliveryBodyState createState() => NewDeliveryBodyState();
// }

// class NewDeliveryBodyState extends State<NewDeliveryBody> {
//   final double cost = 20.0; // Example cost value
//   late final Completer<GoogleMapController> _mapController = Completer();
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

//   @override
//   Widget build(BuildContext context) {
//     return FadedSlideAnimation(
//       beginOffset: const Offset(0, 0.3),
//       endOffset: const Offset(0, 0),
//       slideCurve: Curves.linearToEaseOut,
//       child: Scaffold(
//         drawer: const Account(),
//         appBar: PreferredSize(
//           preferredSize: const Size.fromHeight(70.0),
//           child: Padding(
//             padding: const EdgeInsets.only(top: 12.0),
//             child: AppBar(
//               title: Text(AppLocalizations.of(context)!.newDeliveryTask!,
//                   style: Theme.of(context)
//                       .textTheme
//                       .headlineMedium!
//                       .copyWith(fontWeight: FontWeight.w500)),
//             ),
//           ),
//         ),
//         body: Column(
//           children: <Widget>[
//             Expanded(
//               child: BlocBuilder<OrderMapBloc, OrderMapState>(
//                   builder: (context, state) {
//                 return GoogleMap(
//                   zoomControlsEnabled: false,
//                   polylines: state.polylines,
//                   mapType: MapType.normal,
//                   initialCameraPosition: _initialCameraPosition!,
//                   markers: _markers,
//                   style: mapStyle,
//                   onMapCreated: (GoogleMapController controller) async {
//                     _mapController.complete(controller);
//                     mapStyleController = controller;
//                     setState(() {
//                       _markers.add(
//                         Marker(
//                           markerId: const MarkerId('mark1'),
//                           position: const LatLng(
//                               37.42796133580664, -122.085749655962),
//                           icon: markerss.first,
//                         ),
//                       );
//                       _markers.add(
//                         Marker(
//                           markerId: const MarkerId('mark2'),
//                           position: const LatLng(
//                               37.42496133180663, -122.081743655960),
//                           icon: markerss[1],
//                         ),
//                       );
//                     });
//                   },
//                 );
//               }),
//             ),
//             Column(
//               children: <Widget>[
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16.3),
//                   child: Row(
//                     children: <Widget>[
//                       Padding(
//                         padding: const EdgeInsets.only(
//                             right:
//                                 12.0), // Add spacing between the icon and text
//                         child: Icon(
//                           Icons.directions_car, // Car icon
//                           size: 42.3, // Match the original image size
//                           color: Theme.of(context)
//                               .primaryColor, // Use the primary color or any other color
//                         ),
//                       ),
//                       Expanded(
//                         child: ListTile(
//                           title: Text(
//                             AppLocalizations.of(context)!.vegetable!,
//                             style: Theme.of(context)
//                                 .textTheme
//                                 .bodySmall!
//                                 .copyWith(
//                                     letterSpacing: 0.07,
//                                     fontWeight: FontWeight.bold),
//                           ),
//                           subtitle: Row(
//                             children: <Widget>[
//                               Text(
//                                 '16.5 km ',
//                                 style: Theme.of(context)
//                                     .textTheme
//                                     .titleLarge!
//                                     .copyWith(
//                                         fontSize: 11.7,
//                                         letterSpacing: 0.06,
//                                         color: kMainColor,
//                                         fontWeight: FontWeight.bold),
//                               ),
//                               Text(
//                                 '(20 min)',
//                                 style: Theme.of(context)
//                                     .textTheme
//                                     .titleLarge!
//                                     .copyWith(
//                                         fontSize: 11.7,
//                                         letterSpacing: 0.06,
//                                         color: const Color(0xffc1c1c1)),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//                 Divider(
//                   color: Theme.of(context).cardColor,
//                   thickness: 1.0,
//                 ),
//                 Row(
//                   children: <Widget>[
//                     Padding(
//                         padding: const EdgeInsets.only(
//                             left: 28.0, bottom: 6.0, top: 6.0, right: 10.0),
//                         child: Icon(
//                           Icons.location_on,
//                           size: 14.0,
//                           color: kMainColor,
//                         )),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: <Widget>[
//                         Text(
//                           AppLocalizations.of(context)!.store!,
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodySmall!
//                               .copyWith(
//                                   letterSpacing: 0.05,
//                                   fontWeight: FontWeight.bold),
//                         ),
//                         const SizedBox(
//                           height: 5.0,
//                         ),
//                         Text(
//                           'Kanakapura Main Rd,VISL Layout',
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodySmall!
//                               .copyWith(fontSize: 11.0, letterSpacing: 0.05),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 const SizedBox(
//                   height: 5.0,
//                 ),
//                 Row(
//                   children: <Widget>[
//                     // All children must be inside this list
//                     Padding(
//                       padding: const EdgeInsets.only(
//                           left: 28.0, bottom: 12.0, top: 12.0, right: 10.0),
//                       child: Icon(
//                         Icons.navigation,
//                         size: 14.0,
//                         color: kMainColor,
//                       ),
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: <Widget>[
//                         Text(
//                           'M G Road metro',
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodySmall!
//                               .copyWith(
//                                   letterSpacing: 0.05,
//                                   fontWeight: FontWeight.bold),
//                         ),
//                         const SizedBox(
//                           height: 5.0,
//                         ),
//                         Text(
//                           'MG Road, Shivajinagar, Bengaluru',
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodySmall!
//                               .copyWith(fontSize: 11.0, letterSpacing: 0.05),
//                         ),
//                       ],
//                     ),
//                     const Spacer(), // Pushes the cost box to the end of the row
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 8.0, vertical: 4.0),
//                       decoration: BoxDecoration(
//                         color: Colors.green,
//                         borderRadius: BorderRadius.circular(5.0),
//                       ),
//                       child: Text(
//                         '₹${cost.toStringAsFixed(2)}', // Display the cost variable
//                         style: const TextStyle(
//                           fontSize: 12.0,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(
//                   height: 10.0,
//                 ),
// //                 BottomBar(
// //                   text: AppLocalizations.of(context)!.accept,
// //                   onTap: () => Navigator.popAndPushNamed(context, PageRoutes.acceptedPage),
// //                 ),
//               ],
//             )
//           ],
//         ),
// //       ),
//         bottomNavigationBar: Container(
//           height: 60,
//           color: Colors.white,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               Expanded(
//                 child: GestureDetector(
//                   onTap: () {
//                     // Handle "Accept" action
//                     Navigator.popAndPushNamed(context, PageRoutes.acceptedPage);
//                   },
//                   child: Container(
//                     color: Colors
//                         .green, // Background color for the "Accept" button
//                     child: const Center(
//                       child: Text(
//                         'Accept',
//                         style: TextStyle(
//                           fontSize: 20.0,
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               Expanded(
//                 child: GestureDetector(
//                   onTap: () {
//                     // Handle "Reject" action
//                     // Implement your reject logic here (e.g., show a dialog)
//                     /* showDialog(
//                           context: context,
//                           builder: (BuildContext context) {
//                             return AlertDialog(
//                               title: Text(AppLocalizations.of(context)!.rejectOrder),
//                               content: Text(AppLocalizations.of(context)!.rejectReason),
//                               actions: <Widget>[
//                                 TextButton(
//                                   onPressed: () {
//                                     Navigator.of(context).pop(); // Close the dialog
//                                   },
//                                   child: Text(AppLocalizations.of(context)!.cancel),
//                                 ),
//                                 TextButton(
//                                   onPressed: () {
//                                     // Handle reject action here (e.g., send a request to the server)
//                                     Navigator.of(context).pop(); // Close the dialog
//                                   },
//                                   child: Text(AppLocalizations.of(context)!.reject),
//                                 ),
//                               ],
//                             );
//                           },
//                         ); */
//                     Navigator.popAndPushNamed(context, PageRoutes.acceptedPage);
//                   },
//                   child: Container(
//                     color: Colors.red,
//                     child: const Center(
// //                         text: AppLocalizations.of(context)!.accept,
//                       child: Text(
//                         'Reject',
//                         style: TextStyle(fontSize: 20.0, color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'dart:io';

import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/features/account/presentation/screens/account_page.dart';
import 'package:zye_rides/features/order_map/presentation/bloc/order_map_bloc.dart';
import 'package:zye_rides/features/order_map/presentation/bloc/order_map_state.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:geolocator/geolocator.dart';
import 'package:zye_rides/core/utils/map_utils.dart';

class NewRidePage extends StatelessWidget {
  const NewRidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrderMapBloc>(
      create: (context) => OrderMapBloc()..loadMap(),
      child: const NewDeliveryBody(),
    );
  }
}

class NewDeliveryBody extends StatefulWidget {
  const NewDeliveryBody({super.key});

  @override
  NewDeliveryBodyState createState() => NewDeliveryBodyState();
}

class NewDeliveryBodyState extends State<NewDeliveryBody> {
  final Completer<GoogleMapController> _mapController = Completer();
  GoogleMapController? mapStyleController;
  final Set<Marker> _markers = {};
  CameraPosition _initialCameraPosition = const CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );
  LatLng? _currentLocation;
  Marker? _driverMarker;
  StreamSubscription<Position>? _positionSubscription;
  int _selectedRideIndex = 0;
  final PageController _pageController = PageController();

  // Sample available rides data
  final List<Map<String, dynamic>> _availableRides = [
    {
      'id': '1',
      'type': 'Vegetables',
      'distance': '16.5',
      'time': '20',
      'pickup': 'Fresh Mart',
      'pickup_address': 'Kanakapura Main Rd, VISL Layout',
      'delivery': 'M G Road metro',
      'delivery_address': 'MG Road, Shivajinagar, Bengaluru',
      'fare': '20.00',
      'items': '3',
      'icon': Icons.shopping_basket,
      'icon_color': kMainColor,
    },
    {
      'id': '2',
      'type': 'Groceries',
      'distance': '12.8',
      'time': '15',
      'pickup': 'Supermarket',
      'pickup_address': 'JP Nagar, 1st Phase, Bengaluru',
      'delivery': 'Jayanagar',
      'delivery_address': '9th Block, Jayanagar, Bengaluru',
      'fare': '18.50',
      'items': '5',
      'icon': Icons.local_grocery_store,
      'icon_color': kSecondaryColor,
    },
    {
      'id': '3',
      'type': 'Electronics',
      'distance': '9.2',
      'time': '12',
      'pickup': 'Tech Store',
      'pickup_address': 'MG Road, Brigade Road Junction',
      'delivery': 'Koramangala',
      'delivery_address': '4th Block, Koramangala, Bengaluru',
      'fare': '25.50',
      'items': '1',
      'icon': Icons.devices,
      'icon_color': kAccentColor,
    },
    {
      'id': '4',
      'type': 'Food',
      'distance': '5.7',
      'time': '10',
      'pickup': 'Tasty Bites',
      'pickup_address': 'HSR Layout, Sector 3, Bengaluru',
      'delivery': 'BTM Layout',
      'delivery_address': '2nd Stage, BTM Layout, Bengaluru',
      'fare': '15.00',
      'items': '2',
      'icon': Icons.fastfood,
      'icon_color': kLightAccentColor,
    },
  ];

  @override
  void initState() {
    rootBundle.loadString('images/map_style.txt').then((string) {
      mapStyle = string;
    });
    super.initState();
    _initializeLocationTracking();
    MapUtils.getMarkerPic();

    // Add listener to page controller to update markers when page changes
    _pageController.addListener(() {
      if (_pageController.page != null &&
          _pageController.page!.round() != _selectedRideIndex) {
        setState(() {
          _selectedRideIndex = _pageController.page!.round();
          _updateMapMarkers();
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _positionSubscription?.cancel();
    super.dispose();
  }

  Future<void> _initializeLocationTracking() async {
    try {
      await _getCurrentLocation();
      _startLocationStream();
    } catch (e) {
      print('Location init error: $e');
    }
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
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    final currentLatLng = LatLng(position.latitude, position.longitude);

    setState(() {
      _currentLocation = currentLatLng;
      _initialCameraPosition = CameraPosition(
        target: currentLatLng,
        zoom: 15,
      );
      _driverMarker = _buildDriverMarker(currentLatLng);
    });

    _refreshMarkers();
  }

  void _startLocationStream() {
    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 25,
    );

    _positionSubscription =
        Geolocator.getPositionStream(locationSettings: locationSettings)
            .listen((Position position) {
      final updatedLatLng = LatLng(position.latitude, position.longitude);
      setState(() {
        _currentLocation = updatedLatLng;
        _driverMarker = _buildDriverMarker(updatedLatLng);
      });
      _refreshMarkers();
    });
  }

  Marker _buildDriverMarker(LatLng position) {
    return Marker(
      markerId: const MarkerId('driver'),
      position: position,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      infoWindow: const InfoWindow(title: 'You are here'),
    );
  }

  Future<void> _animateToCurrentLocation() async {
    if (_currentLocation == null || !_mapController.isCompleted) return;
    final controller = await _mapController.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: _currentLocation!, zoom: 16),
      ),
    );
  }

  void _updateMapMarkers() {
    _refreshMarkers();
  }

  void _refreshMarkers() {
    // This would normally use real coordinates from your data
    // For this example, we'll use slightly modified coordinates for visual effect
    final double latOffset = 0.002 * _selectedRideIndex;
    final double lngOffset = 0.003 * _selectedRideIndex;

    final updatedMarkers = <Marker>{
      Marker(
        markerId: const MarkerId('pickup'),
        position: LatLng(
          37.42796133580664 + latOffset,
          -122.085749655962 + lngOffset,
        ),
        icon: markerss.first,
      ),
      Marker(
        markerId: const MarkerId('delivery'),
        position: LatLng(
          37.42496133180663 + latOffset,
          -122.081743655960 + lngOffset,
        ),
        icon: markerss[1],
      ),
    };

    if (_driverMarker != null) {
      updatedMarkers.add(_driverMarker!);
    }

    setState(() {
      _markers
        ..clear()
        ..addAll(updatedMarkers);
    });

    // Move camera to show both markers
    if (mapStyleController != null) {
      mapStyleController!.animateCamera(
        CameraUpdate.newLatLngBounds(
          LatLngBounds(
            southwest: LatLng(
              37.42496133180663 + latOffset - 0.01,
              -122.085749655962 + lngOffset - 0.01,
            ),
            northeast: LatLng(
              37.42796133580664 + latOffset + 0.01,
              -122.081743655960 + lngOffset + 0.01,
            ),
          ),
          50, // padding
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadedSlideAnimation(
      beginOffset: const Offset(0, 0.3),
      endOffset: const Offset(0, 0),
      slideCurve: Curves.easeOutQuint,
      child: Scaffold(
        drawer: const Account(),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: kVeryLightPurple.withOpacity(0.8),
          title: Text(
            AppLocalizations.of(context)!.newDeliveryTask ??
                'New Delivery Task',
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.menu, color: Colors.black87),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
          actions: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
              decoration: BoxDecoration(
                color: kMainColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.motorcycle,
                    size: 16,
                    color: kMainColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${_availableRides.length} Rides',
                    style: TextStyle(
                      color: kMainColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        body: Stack(
          children: [
            // Google Map
            BlocBuilder<OrderMapBloc, OrderMapState>(
              builder: (context, state) {
                return GoogleMap(
                  zoomControlsEnabled: false,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  polylines: state.polylines,
                  mapType: MapType.normal,
                  initialCameraPosition: _initialCameraPosition,
                  markers: _markers,
                  style: mapStyle,
                  onMapCreated: (GoogleMapController controller) async {
                    _mapController.complete(controller);
                    mapStyleController = controller;
                    _updateMapMarkers();
                    _animateToCurrentLocation();
                  },
                );
              },
            ),

            // Current location info card
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: SafeArea(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: kMainColor.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.navigation_rounded,
                          color: kMainColor,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Current Location',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[800],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _currentLocation == null
                                  ? 'Fetching GPS fix...'
                                  : 'Lat: ${_currentLocation!.latitude.toStringAsFixed(5)}, '
                                      'Lng: ${_currentLocation!.longitude.toStringAsFixed(5)}',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed:
                            _currentLocation == null ? null : _animateToCurrentLocation,
                        icon: Icon(
                          Icons.my_location,
                          color: _currentLocation == null
                              ? Colors.grey
                              : kMainColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // My Location Button
            Positioned(
              right: 16,
              bottom: 220, // Adjusted position to match new card height
              child: FloatingActionButton.small(
                heroTag: 'locationButton',
                backgroundColor: kVeryLightPurple.withOpacity(0.9),
                elevation: 2,
                onPressed: () async {
                  await _animateToCurrentLocation();
                },
                child: Icon(
                  Icons.my_location_rounded,
                  color: kMainColor,
                  size: 20,
                ),
              ),
            ),

            // Ride counting indicator
            Positioned(
              bottom: 204, // Adjusted
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _availableRides.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: _selectedRideIndex == index ? 12 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: _selectedRideIndex == index
                          ? kMainColor
                          : Colors.grey[300],
                    ),
                  ),
                ),
              ),
            ),

            // Ride cards slider
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SizedBox(
                height: 215, // Reduced height to match exact constraints
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _availableRides.length,
                  itemBuilder: (context, index) {
                    return _buildCardWithFlexibleHeight(index);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Redesigned card with flexible height components optimized for height constraints
  Widget _buildCardWithFlexibleHeight(int index) {
    final ride = _availableRides[index];
    final isSelected = index == _selectedRideIndex;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.fromLTRB(
        isSelected ? 16 : 24,
        4, // Reduced margin
        isSelected ? 16 : 24,
        8, // Reduced margin
      ),
      decoration: BoxDecoration(
        color: kVeryLightPurple.withOpacity(0.8),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? Colors.black.withOpacity(0.12)
                : Colors.black.withOpacity(0.06),
            blurRadius: isSelected ? 12 : 6,
            spreadRadius: isSelected ? 1 : 0.5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment
            .start, // Align everything to the left for consistency
        children: [
          // Header with reduced padding
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
            child: Row(
              children: [
                // Icon in colorful circle (smaller)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: ride['icon_color'].withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    ride['icon'],
                    color: ride['icon_color'],
                    size: 16,
                  ),
                ),
                const SizedBox(width: 8),
                // Type and metadata
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ride['type'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.shopping_bag_outlined,
                            size: 10,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(width: 2),
                          Text(
                            '${ride['items']} items',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            Icons.access_time,
                            size: 10,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(width: 2),
                          Text(
                            '${ride['time']} min',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Price and distance (simplified)
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: kMainColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '₹${ride['fare']}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: kMainColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${ride['distance']} km',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: kMainColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Thin divider
          Divider(height: 1, thickness: 1, color: Colors.grey[200]),

          // Locations with reduced spacing
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Pickup location
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 14,
                      color: kMainColor,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ride['pickup'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            ride['pickup_address'],
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Journey line (smaller)
                Padding(
                  padding: const EdgeInsets.only(left: 7),
                  child: Container(
                    width: 1,
                    height: 10,
                    color: Colors.grey[300],
                  ),
                ),

                // Delivery location
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.flag,
                      size: 14,
                      color: kMainColor,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ride['delivery'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            ride['delivery_address'],
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Auto-expanding spacer
          const Spacer(),

          // Bottom buttons with reduced padding
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _showRejectDialog(ride),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red[700],
                      side: BorderSide(color: Colors.red[200]!),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      minimumSize: const Size(0, 32), // Reduced height
                    ),
                    child: const Text(
                      'Reject',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _acceptRide(ride),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kMainColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      minimumSize: const Size(0, 32), // Reduced height
                    ),
                    child: const Text(
                      'Accept',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _acceptRide(Map<String, dynamic> ride) {
    // Show a confirmation dialog with improved design
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: kMainColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle_outline,
                color: kMainColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Accept Ride',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'You are about to accept a ${ride['type']} delivery (${ride['distance']} km).',
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: kMainColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: kMainColor.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.payments_outlined,
                    color: kMainColor,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Fare: ₹${ride['fare']}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: kMainColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.pop();
              context.go("/ride/accepted");
              // Navigator.pop(context);
              // Navigator.pushReplacementNamed(context, PageRoutes.acceptedPage);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: kMainColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text(
              'Confirm',
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  void _showRejectDialog(Map<String, dynamic> ride) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red[50],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.cancel_outlined,
                color: Colors.red[700],
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Reject Ride',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Please select a reason for rejecting this ride:',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            _buildRejectReasonOption('Distance too far'),
            _buildRejectReasonOption('Busy with another order'),
            _buildRejectReasonOption('Area not serviceable'),
            _buildRejectReasonOption('Other reason'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.pop();
              // Show next ride or navigate back
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[700],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text(
              'Reject',
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildRejectReasonOption(String reason) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Icon(
            Icons.radio_button_unchecked,
            size: 16,
            color: Colors.grey[600],
          ),
          const SizedBox(width: 10),
          Text(
            reason,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
