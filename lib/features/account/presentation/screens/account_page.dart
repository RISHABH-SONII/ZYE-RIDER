import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:go_router/go_router.dart';
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/helpers/shared_pref_helper/shared_pref_helper.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/core/theme/style.dart';
import 'package:zye_rides/features/account/presentation/bloc/map_screen_bloc.dart';
import 'package:zye_rides/features/account/presentation/bloc/map_screen_state.dart';
import 'package:zye_rides/features/order_map/presentation/bloc/order_map_bloc.dart';
import 'package:zye_rides/features/order_map/presentation/bloc/order_map_state.dart';
import 'package:zye_rides/core/constants/app_routes.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/utils/map_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/services/mqtt_service.dart';
import '../../../../core/widgets/drawer.dart';
import '../bloc/map_screen_event.dart';

// Widget _buildProfileInfoItem(
//   BuildContext context, {
//   required IconData icon,
//   required String value,
// }) {
//   return Expanded(
//     child: Container(
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Icon(
//             icon,
//             size: 16,
//             color: kMainColor,
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black87,
//               ),
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  final Completer<GoogleMapController> _mapController = Completer();
  GoogleMapController? mapStyleController;
  final Set<Marker> _markers = {};
  CameraPosition _initialCameraPosition = const CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 15,
  );
  LatLng? _currentLocation;
  late final MapScreenBloc _mapScreenBloc;
  StreamSubscription<Position>? _uiLocationSubscription;

  @override
  void initState() {
    _mapScreenBloc = MapScreenBloc(mqttService: MqttService());
    rootBundle.loadString('images/map_style.txt').then((string) {
      mapStyle = string;
    });
    super.initState();
    MapUtils.getMarkerPic();
    _initLocationTracking();
  }

  Future<void> _applyLocationToMap(LatLng newLocation,
      {bool animateCamera = true, double? bearing}) async {
    if (!mounted) return;
    setState(() {
      _currentLocation = newLocation;
      _markers.removeWhere((m) => m.markerId.value == 'currentLocation');
      _markers.add(
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: newLocation,
          icon: markerss.isNotEmpty
              ? markerss.first
              : BitmapDescriptor.defaultMarker,
        ),
      );
      if (!_mapController.isCompleted) {
        _initialCameraPosition = CameraPosition(
          target: newLocation,
          zoom: 15,
        );
      }
    });

    if (_mapController.isCompleted && animateCamera) {
      final controller = await _mapController.future;
      controller.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: newLocation,
            zoom: 17,
            tilt: 45,
            bearing: bearing ?? 0,
          ),
        ),
      );
    }
  }

  Future<bool> _ensureLocationAccess() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('⚠️ Location services are disabled.');
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('🚫 Location permissions denied.');
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print('❌ Location permissions permanently denied.');
      return false;
    }
    return true;
  }

  Future<void> _initLocationTracking() async {
    final granted = await _ensureLocationAccess();
    if (!granted) return;

    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );
      await _applyLocationToMap(
        LatLng(position.latitude, position.longitude),
        animateCamera: false,
        bearing: position.heading,
      );
    } catch (e) {
      print('⚠️ Failed to fetch current location: $e');
    }

    await _uiLocationSubscription?.cancel();
    _uiLocationSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 5,
      ),
    ).listen(
      (position) {
        _applyLocationToMap(
          LatLng(position.latitude, position.longitude),
          bearing: position.heading,
        );
      },
      onError: (error) {
        print('⚠️ UI location stream error: $error');
      },
    );
  }

  @override
  void dispose() {
    mapStyleController?.dispose();
    _uiLocationSubscription?.cancel();
    _mapScreenBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MapScreenBloc>.value(
      value: _mapScreenBloc,
      child: MultiBlocListener(
        listeners: [
          BlocListener<MapScreenBloc, MapScreenState>(
            listenWhen: (previous, current) =>
                previous.lat != current.lat || previous.lng != current.lng,
            listener: (context, state) {
              if (state.lat != null && state.lng != null) {
                _applyLocationToMap(
                  LatLng(state.lat!, state.lng!),
                  bearing: 0,
                );
              }
            },
          ),
          BlocListener<MapScreenBloc, MapScreenState>(
            listenWhen: (previous, current) =>
                previous.errorMessage != current.errorMessage &&
                current.errorMessage != null,
            listener: (context, state) {
              final messenger = ScaffoldMessenger.of(context);
              messenger.hideCurrentSnackBar();
              messenger.showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage!),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.red[700],
                ),
              );
            },
          ),
          BlocListener<MapScreenBloc, MapScreenState>(
            listenWhen: (previous, current) =>
                previous.lastPublishTime != current.lastPublishTime &&
                current.lastPublishTime != null,
            listener: (context, state) {
              final messenger = ScaffoldMessenger.of(context);
              messenger.hideCurrentSnackBar();
              messenger.showSnackBar(
                SnackBar(
                  content: Text(
                    state.lastPublishDetails ??
                        'Location updated & shared at ${state.lastPublishTime}',
                  ),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.green[600],
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
        child: BlocBuilder<MapScreenBloc, MapScreenState>(
          builder: (context, state) {
            final bloc = context.read<MapScreenBloc>();
            final isOnline = state.isOnline;
            final isOffline = !isOnline;
            final isProcessing = state.isProcessing;
            final statusSubtitle = state.isProcessing
                ? 'Updating status...'
                : (isOffline
                    ? 'You are currently offline'
                    : 'You are available to accept rides');
            return Scaffold(
              appBar: AppBar(
                elevation: 0,
                backgroundColor: Colors.white,
                centerTitle: false,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isOffline
                          ? AppLocalizations.of(context)!.offlineText ?? 'Offline'
                          : AppLocalizations.of(context)!.onlineText ?? 'Online',
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      statusSubtitle,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
                actions: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: _buildStatusToggle(bloc, isOnline, isProcessing),
                  ),
                ],
              ),
              drawer: Account(phone: widget.phone),
              body: Stack(
                children: <Widget>[
                BlocBuilder<OrderMapBloc, OrderMapState>(
                  builder: (context, state) {
                    if (_currentLocation == null) {
                      return Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            CircularProgressIndicator(),
                            SizedBox(height: 12),
                            Text(
                              'Fetching your location…',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    return GoogleMap(
                      zoomControlsEnabled: false,
                      mapType: MapType.normal,
                      initialCameraPosition: _initialCameraPosition,
                      markers: _markers,
                      style: mapStyle,
                      onMapCreated: (GoogleMapController controller) async {
                        if (!_mapController.isCompleted) {
                          _mapController.complete(controller);
                        }
                        mapStyleController = controller;
                        controller.animateCamera(
                          CameraUpdate.newCameraPosition(
                            CameraPosition(
                              target: _currentLocation!,
                              zoom: 17,
                            ),
                          ),
                        );
                      },
                      myLocationEnabled: true,
                      myLocationButtonEnabled: false,
                    );
                  },
                ),

                  // Location Button
                  Positioned(
                    right: 16,
                    bottom: isOffline ? 250 : 100,
                    child: FloatingActionButton.small(
                      heroTag: 'locationButton',
                      backgroundColor: Colors.white,
                      elevation: 2,
                      onPressed: () async {
                        if (_currentLocation != null &&
                            _mapController.isCompleted) {
                          final GoogleMapController controller =
                              await _mapController.future;
                          controller.animateCamera(
                            CameraUpdate.newCameraPosition(
                              CameraPosition(
                                target: _currentLocation!,
                                zoom: 18,
                              ),
                            ),
                          );
                        }
                      },
                      child: Icon(
                        Icons.my_location_rounded,
                        color: kMainColor,
                        size: 20,
                      ),
                    ),
                  ),

                  if (isOffline)
                    Positioned(
                      bottom: 20,
                      left: 0,
                      right: 0,
                      child: _buildStatsSummaryCard(),
                    ),
                ],
              ),
              floatingActionButton: isOnline
                  ? FloatingActionButton.extended(
                      onPressed: () {
                        context.push("/ride/new");
                      },
                      backgroundColor: kMainColor,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      icon:
                          const Icon(Icons.list_alt_rounded, color: Colors.white),
                      label: const Text('New Rides',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    )
                  : null,
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatusToggle(
      MapScreenBloc bloc, bool isOnline, bool isProcessing) {
    final isOffline = !isOnline;
    final label = isOffline
        ? AppLocalizations.of(context)!.goOnline ?? 'Go Online'
        : AppLocalizations.of(context)!.goOffline ?? 'Go Offline';
    final icon =
        isOffline ? Icons.play_circle_fill_rounded : Icons.stop_circle_rounded;
    final backgroundColor = isOffline ? kMainColor : const Color(0xffff3939);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      child: ElevatedButton(
        onPressed: () {
          if (isProcessing) return;
          bloc.add(ToggleDriverOnline());
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!isProcessing) ...[
              Icon(icon, size: 16),
              const SizedBox(width: 6),
            ] else ...[
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              isProcessing ? 'Please wait' : label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSummaryCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: kLightGradient,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.insights_rounded,
                  color: kMainColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  "Today's Summary",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kMainColor,
                  ),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'May 14, 2025',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: kMainColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Stats
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                _buildSummaryItem(
                  context,
                  icon: Icons.delivery_dining,
                  value: '64',
                  label: AppLocalizations.of(context)!.orders ?? 'Orders',
                ),
                _buildDivider(),
                _buildSummaryItem(
                  context,
                  icon: Icons.directions_car,
                  value: '68 km',
                  label: AppLocalizations.of(context)!.ride ?? 'Ride',
                ),
                _buildDivider(),
                _buildSummaryItem(
                  context,
                  icon: Icons.account_balance_wallet,
                  value: '\$302.50',
                  label: AppLocalizations.of(context)!.earnings ?? 'Earnings',
                ),
              ],
            ),
          ),

          // View details button
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Colors.grey[200]!,
                  width: 1,
                ),
              ),
            ),
            child: Center(
              child: TextButton.icon(
                onPressed: () {
                  context.push("/insights");
                  // Navigator.pushNamed(context, PageRoutes.insightPage);
                },
                icon: Icon(
                  Icons.analytics_outlined,
                  size: 16,
                  color: kMainColor,
                ),
                label: Text(
                  'View Full Statistics',
                  style: TextStyle(
                    color: kMainColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 40,
      width: 1,
      color: Colors.grey[300],
    );
  }

  Widget _buildSummaryItem(
    BuildContext context, {
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: kMainColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: kMainColor,
            size: 20,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}
