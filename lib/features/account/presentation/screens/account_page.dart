import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/core/theme/style.dart';
import 'package:zye_rides/features/account/presentation/bloc/map_screen_bloc.dart';
import 'package:zye_rides/features/account/presentation/bloc/map_screen_state.dart';

import '../../../../core/services/mqtt_service.dart';
import '../../../../core/widgets/drawer.dart';
import '../bloc/map_screen_event.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  final Completer<GoogleMapController> _mapController = Completer();
  final Set<Marker> _markers = {};

  CameraPosition _initialCameraPosition = const CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 15,
  );

  LatLng? _currentLocation;
  BitmapDescriptor? _driverMarker;

  late final MapScreenBloc _mapScreenBloc;
  StreamSubscription<Position>? _uiLocationSubscription;

  @override
  void initState() {
    super.initState();
    _mapScreenBloc = MapScreenBloc(mqttService: MqttService());
    _loadCustomMarker();
    _initLocationTracking();
  }

  Future<void> _loadCustomMarker() async {
    _driverMarker = await _createBitmapDescriptor(
      AppImages.deliveryMan,
    );
    if (mounted) setState(() {});
  }

  Future<BitmapDescriptor> _createBitmapDescriptor(String assetPath) async {
    final ui.PictureRecorder recorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(recorder);

    const double size = 110;
    const double imageSize = 70;

    // Load image from assets
    final ui.Image markerImage = await _loadImage(assetPath);

    // Draw image
    paintImage(
      canvas: canvas,
      image: markerImage,
      rect: const Rect.fromLTWH(0, 0, imageSize, imageSize * 1.1),
      fit: BoxFit.contain,
    );

    // Final picture to bytes
    final ui.Image finalImage =
        await recorder.endRecording().toImage(size.toInt(), size.toInt());
    final byteData = await finalImage.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.bytes(byteData!.buffer.asUint8List());
  }

  Future<ui.Image> _loadImage(String asset) async {
    final ByteData data = await rootBundle.load(asset);
    final ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    final ui.FrameInfo fi = await codec.getNextFrame();
    return fi.image;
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
          icon: _driverMarker ?? BitmapDescriptor.defaultMarker,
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

  Future<void> _initLocationTracking() async {
    final granted = await _checkPermissions();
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

  Future<bool> _checkPermissions() async {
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

  @override
  void dispose() {
    _uiLocationSubscription?.cancel();
    _mapScreenBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MapScreenBloc, MapScreenState>(
      listenWhen: (previous, current) {
        return previous.lat != current.lat ||
            previous.lng != current.lng ||
            previous.errorMessage != current.errorMessage ||
            previous.lastPublishTime != current.lastPublishTime;
      },
      listener: (context, state) async {
        // 1. Location update
        if (state.lat != null && state.lng != null) {
          await _applyLocationToMap(
            LatLng(state.lat!, state.lng!),
            bearing: 0,
          );
        }

        // 2. Error message
        if (state.errorMessage != null) {
          if (!mounted) return;
          final messenger = ScaffoldMessenger.of(context);
          messenger.hideCurrentSnackBar();
          messenger.showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.red[700],
            ),
          );
        }

        // 3. Publish success
        if (state.lastPublishTime != null) {
          if (!mounted) return;
          final messenger = ScaffoldMessenger.of(context);
          messenger.hideCurrentSnackBar();
          messenger.showSnackBar(
            SnackBar(
              content: Text(
                state.lastPublishDetails ??
                    'Location updated at ${state.lastPublishTime}',
              ),
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.green[600],
              duration: const Duration(seconds: 1),
            ),
          );
        }
      },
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
          appBar: _buildAppBar(
              context, isOffline, statusSubtitle, bloc, isOnline, isProcessing),
          drawer: const DrawerProvider(),
          body: Stack(
            children: <Widget>[
              _currentLocation == null ? _buildLoadingView() : _buildGoogleMap(),
              Positioned(
                top: 20,
                right: 20,
                child: _buildMapControls(context, state),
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
                  onPressed: () => context.push("/ride/new"),
                  backgroundColor: kMainColor,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  icon: const Icon(Icons.list_alt_rounded, color: Colors.white),
                  label: const Text('New Rides',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                )
              : null,
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        );
      },
    );
  }

  Widget _buildLoadingView() {
    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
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

  Widget _buildGoogleMap() {
    return GoogleMap(
      zoomControlsEnabled: false,
      mapType: MapType.normal,
      initialCameraPosition: _initialCameraPosition,
      markers: _markers,
      // style: mapStyle,
      myLocationEnabled: false,
      myLocationButtonEnabled: false,
      onMapCreated: (GoogleMapController controller) async {
        if (!_mapController.isCompleted) {
          _mapController.complete(controller);
        }
        controller.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: _currentLocation!,
              zoom: 17,
            ),
          ),
        );
      },
    );
  }

  Widget _buildMapControls(BuildContext context, MapScreenState state) {
    return Column(
      children: [
        // My Location Button
        Container(
          height: 35,
          width: 35,
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF167489),
            border: Border.all(color: Colors.white, width: 1.5),
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 6,
                spreadRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.my_location, color: Colors.white, size: 16),
            onPressed: () async {
              if (_currentLocation != null && _mapController.isCompleted) {
                final controller = await _mapController.future;
                controller.animateCamera(
                  CameraUpdate.newLatLngZoom(_currentLocation!, 15),
                );
              }
            },
          ),
        ),

        // Zoom In Button
        Container(
          height: 35,
          width: 35,
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF167489),
            border: Border.all(color: Colors.white, width: 1.5),
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 6,
                spreadRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.add, color: Colors.white, size: 16),
            onPressed: () async {
              if (_mapController.isCompleted) {
                final controller = await _mapController.future;
                controller.animateCamera(CameraUpdate.zoomIn());
              }
            },
          ),
        ),

        // Zoom Out Button
        Container(
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            color: const Color(0xFF167489),
            border: Border.all(color: Colors.white, width: 1.5),
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 6,
                spreadRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.remove, color: Colors.white, size: 16),
            onPressed: () async {
              if (_mapController.isCompleted) {
                final controller = await _mapController.future;
                controller.animateCamera(CameraUpdate.zoomOut());
              }
            },
          ),
        ),
      ],
    );
  }

  // PreferredSizeWidget _buildAppBar(bool isOffline, String statusSubtitle,
  //     MapScreenBloc bloc, bool isOnline, bool isProcessing) {
  //   return AppBar(
  //     elevation: 0,
  //     backgroundColor: Colors.transparent,
  //     toolbarHeight: 60,
  //     flexibleSpace: Container(
  //       decoration: BoxDecoration(
  //         gradient: LinearGradient(
  //           begin: Alignment.topLeft,
  //           end: Alignment.bottomRight,
  //           colors: isOffline
  //               ? [
  //                   const Color(0xFF64748B),
  //                   const Color(0xFF475569),
  //                 ]
  //               : [
  //                   kMainColor,
  //                   kMainColor.withOpacity(0.8),
  //                 ],
  //         ),
  //       ),
  //       child: Container(
  //         decoration: BoxDecoration(
  //           gradient: LinearGradient(
  //             begin: Alignment.topCenter,
  //             end: Alignment.bottomCenter,
  //             colors: [
  //               Colors.black.withOpacity(0.1),
  //               Colors.transparent,
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //     title: Row(
  //       children: [
  //         // Animated Status Badge
  //         Container(
  //           padding: const EdgeInsets.all(3),
  //           decoration: BoxDecoration(
  //             shape: BoxShape.circle,
  //             gradient: LinearGradient(
  //                 colors: isOffline
  //                     ? [Colors.white30, Colors.white10]
  //                     : [Colors.white30, Colors.white10]),
  //           ),
  //           child: Container(
  //             width: 44,
  //             height: 44,
  //             decoration: BoxDecoration(
  //               shape: BoxShape.circle,
  //               color: Colors.white,
  //               boxShadow: [
  //                 BoxShadow(
  //                   color: isOffline
  //                       ? Colors.grey.withOpacity(0.3)
  //                       : Colors.green.withOpacity(0.4),
  //                   blurRadius: 12,
  //                   spreadRadius: 2,
  //                 ),
  //               ],
  //             ),
  //             child: Stack(
  //               alignment: Alignment.center,
  //               children: [
  //                 Icon(
  //                   isOffline ? Icons.cloud_off : Icons.cloud_done,
  //                   color: isOffline ? Colors.grey[600] : kMainColor,
  //                   size: 24,
  //                 ),
  //                 if (!isOffline)
  //                   Positioned(
  //                     top: 4,
  //                     right: 4,
  //                     child: Container(
  //                       width: 10,
  //                       height: 10,
  //                       decoration: BoxDecoration(
  //                         shape: BoxShape.circle,
  //                         color: const Color(0xFF10B981),
  //                         border: Border.all(color: Colors.white, width: 2),
  //                       ),
  //                     ),
  //                   ),
  //               ],
  //             ),
  //           ),
  //         ),
  //         const SizedBox(width: 12),
  //         // Status Text
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             children: [
  //               Text(
  //                 isOffline
  //                     ? AppLocalizations.of(context)!.offlineText ?? 'Offline'
  //                     : AppLocalizations.of(context)!.onlineText ?? 'Online',
  //                 style: const TextStyle(
  //                   color: Colors.white,
  //                   fontSize: 20,
  //                   fontWeight: FontWeight.w800,
  //                   letterSpacing: 0.3,
  //                   shadows: [
  //                     Shadow(
  //                       color: Colors.black26,
  //                       offset: Offset(0, 1),
  //                       blurRadius: 2,
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //               const SizedBox(height: 2),
  //               Row(
  //                 children: [
  //                   Container(
  //                     width: 4,
  //                     height: 4,
  //                     decoration: BoxDecoration(
  //                       shape: BoxShape.circle,
  //                       color: Colors.white.withOpacity(0.8),
  //                     ),
  //                   ),
  //                   const SizedBox(width: 6),
  //                   Expanded(
  //                     child: Text(
  //                       statusSubtitle,
  //                       style: TextStyle(
  //                         color: Colors.white.withOpacity(0.95),
  //                         fontSize: 13,
  //                         fontWeight: FontWeight.w500,
  //                         height: 1.2,
  //                       ),
  //                       overflow: TextOverflow.ellipsis,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //     actions: <Widget>[
  //       Padding(
  //         padding: const EdgeInsets.only(right: 12),
  //         child: _buildStatusToggle(bloc, isOnline, isProcessing),
  //       ),
  //     ],
  //   );
  // }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    bool isOffline,
    String statusSubtitle,
    MapScreenBloc bloc,
    bool isOnline,
    bool isProcessing,
  ) {
    return AppBar(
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
          child: _buildStatusToggle(context, bloc, isOnline, isProcessing),
        ),
      ],
    );
  }

  Widget _buildStatusToggle(
    BuildContext context,
    MapScreenBloc bloc,
    bool isOnline,
    bool isProcessing,
  ) {
    final isOffline = !isOnline;
    final label = isProcessing
        ? 'Please wait...'
        : isOffline
            ? AppLocalizations.of(context)!.goOnline ?? 'Go Online'
            : AppLocalizations.of(context)!.goOffline ?? 'Go Offline';

    // Gradient backgrounds for sleek look
    final gradientColors = isProcessing
        ? [Colors.grey.shade400, Colors.grey.shade500]
        : isOffline
            ? [const Color(0xFF00C853), const Color(0xFF009624)] // Green gradient
            : [const Color(0xFFFF3B30), const Color(0xFFD50000)]; // Red gradient

    return GestureDetector(
      onTap: isProcessing ? null : () => bloc.add(ToggleDriverOnline()),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
              color: (isOffline ? Colors.greenAccent : Colors.redAccent).withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: isProcessing
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Icon(
                      isOffline
                          ? Icons.play_circle_fill_rounded
                          : Icons.stop_circle_rounded,
                      size: 18,
                      color: Colors.white,
                      key: ValueKey(isOffline),
                    ),
            ),
            const SizedBox(width: 8),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13.5,
                color: Colors.white,
                letterSpacing: 0.3,
              ),
              child: Text(label, key: ValueKey(label)),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildStatusToggle(
  //     MapScreenBloc bloc, bool isOnline, bool isProcessing)
  // {
  //   final isOffline = !isOnline;
  //   final label = isOffline
  //       ? AppLocalizations.of(context)!.goOnline ?? 'Go Online'
  //       : AppLocalizations.of(context)!.goOffline ?? 'Go Offline';
  //   final backgroundColor = Colors.transparent;
  //
  //
  //   return AnimatedContainer(
  //     duration: const Duration(milliseconds: 300),
  //     child: Container(
  //       decoration: BoxDecoration(
  //         borderRadius: BorderRadius.circular(20),
  //         border: Border.all(
  //           color: isOffline ? const Color(0xFF10B981) : const Color(0xFFEF4444)
  //         )
  //         // boxShadow: [
  //         //   BoxShadow(
  //         //     color: backgroundColor.withOpacity(0.4),
  //         //     blurRadius: 12,
  //         //     offset: const Offset(0, 4),
  //         //   ),
  //         // ],
  //       ),
  //       // child: ElevatedButton(
  //       //   onPressed: () {
  //       //     if (isProcessing) return;
  //       //     bloc.add(ToggleDriverOnline());
  //       //   },
  //       //   style: ElevatedButton.styleFrom(
  //       //     backgroundColor: backgroundColor,
  //       //     foregroundColor: Colors.white,
  //       //     elevation: 0,
  //       //     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
  //       //     shape: RoundedRectangleBorder(
  //       //       borderRadius: BorderRadius.circular(20),
  //       //     ),
  //       //   ),
  //       child: GestureDetector(
  //         onTap: () {
  //           if (isProcessing) return;
  //           bloc.add(ToggleDriverOnline());
  //         },
  //         child: Container(
  //           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
  //           decoration: BoxDecoration(
  //             color: backgroundColor,
  //             shape: BoxShape.rectangle,
  //             borderRadius: BorderRadius.circular(20),
  //           ),
  //           child: Row(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               if (!isProcessing) ...[
  //                 Container(
  //                   padding: const EdgeInsets.all(2),
  //                   decoration: BoxDecoration(
  //                     color: Colors.white.withOpacity(0.25),
  //                     shape: BoxShape.circle,
  //                   ),
  //                   child: Icon(
  //                     isOffline ? Icons.play_arrow_rounded : Icons.stop_rounded,
  //                     size: 16,
  //                     color: isOffline ? Colors.white : Colors.white,
  //                   ),
  //                 ),
  //                 const SizedBox(width: 8),
  //               ] else ...[
  //                 const SizedBox(
  //                   width: 18,
  //                   height: 18,
  //                   child: CircularProgressIndicator(
  //                     strokeWidth: 2.5,
  //                     valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
  //                   ),
  //                 ),
  //                 const SizedBox(width: 4),
  //               ],
  //               Text(
  //                 isProcessing ? 'Updating...' : label,
  //                 style: const TextStyle(
  //                   fontWeight: FontWeight.w700,
  //                   fontSize: 12,
  //                   letterSpacing: 0.3,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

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
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                onPressed: () => context.push("/insights"),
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

  Widget _buildDivider() {
    return Container(
      height: 40,
      width: 1,
      color: Colors.grey[300],
    );
  }
}
