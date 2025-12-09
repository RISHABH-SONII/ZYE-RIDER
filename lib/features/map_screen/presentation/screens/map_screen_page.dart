import 'dart:async';
import 'dart:ui' as ui;
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:zye_rides/core/constants/app_images.dart';
import 'package:zye_rides/core/localization/app_localization/locales.dart';
import 'package:zye_rides/core/services/driver_service.dart';
import 'package:zye_rides/core/theme/colors.dart';
import 'package:zye_rides/core/theme/style.dart';
import 'package:zye_rides/core/widgets/app_toast.dart';
import 'package:zye_rides/features/map_screen/presentation/bloc/map_screen_bloc.dart';
import 'package:zye_rides/features/map_screen/presentation/bloc/map_screen_state.dart';
import 'package:zye_rides/features/map_screen/presentation/screens/widget/verify_otp_dialog_body.dart';
import '../../../../core/widgets/drawer.dart';
import '../bloc/map_screen_event.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late AudioPlayer _audioPlayer;
  StreamSubscription? _rideSub;

  final Completer<GoogleMapController> _mapController = Completer();

  BitmapDescriptor? _driverMarker;

  MapScreenState? _lastBlocState;

  bool _isOtpDialogOpen = false;
  bool _isInitialLocationSet = false;


  @override
  void initState() {
    super.initState();

    _audioPlayer = AudioPlayer();
    _loadCustomMarker();

    _rideSub = RideRequestProvider.rideStream.listen((data) {
      _playRideRingtone();
      context.read<MapScreenBloc>().add(RideRequestReceived(data));
    });
    context.read<MapScreenBloc>().add(FetchInitialLocation());
  }

  @override
  void dispose() {
    _audioPlayer.stop();
    _audioPlayer.dispose();
    _rideSub?.cancel();
    super.dispose();
  }

  // ---------------- AUDIO ----------------

  Future<void> _playRideRingtone() async {
    try {
      await _audioPlayer.stop(); // stop old playback
      await _audioPlayer.setReleaseMode(
          ReleaseMode.loop); // repeat until user accepts or closes
      await _audioPlayer.play(AssetSource('sounds/alert-33762.mp3'));
    } catch (e) {
      print("Audio error: $e");
    }
  }

  // ---------------- MARKER IMAGE ----------------

  Future<void> _loadCustomMarker() async {
    _driverMarker = await _createBitmapDescriptor(AppImages.cabMarker);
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
    final byteData =
        await finalImage.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.bytes(byteData!.buffer.asUint8List());
  }

  Future<ui.Image> _loadImage(String asset) async {
    final ByteData data = await rootBundle.load(asset);
    final ui.Codec codec =
        await ui.instantiateImageCodec(data.buffer.asUint8List());
    final ui.FrameInfo fi = await codec.getNextFrame();
    return fi.image;
  }

  // ---------------- MAP HELPERS ----------------

  
  Set<Marker> _buildMarkers(MapScreenState state) {
    final markers = Set<Marker>.from(state.markers);

    if (state.lat != null && state.lng != null) {
      // Use animated values from BLoC state (smooth movement handled in BLoC)
      final position = state.animatedLat != null && state.animatedLng != null
          ? LatLng(state.animatedLat!, state.animatedLng!)
          : LatLng(state.lat!, state.lng!);
      
      final bearing = state.animatedBearing ?? state.bearing ?? 0.0;

      markers.removeWhere((m) => m.markerId.value == 'currentLocation');
      markers.add(
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: position,
          icon: _driverMarker ?? BitmapDescriptor.defaultMarker,
          rotation: bearing,
          anchor: const Offset(0.5, 0.5),
        ),
      );
    }

    return markers;
  }

  EdgeInsets _getMapPadding(MapScreenState state) {
    double topPadding = 100.0; // Space for header
    double bottomPadding = 0.0;

    // Add padding when showing the ride request card
    if (state.rideRequest != null) {
      final accepted = state.isRideRequestAccepted ?? false;
      final otpVerified = state.isOtpVerified ?? false;

      if (!accepted) {
        bottomPadding = 320.0; // Height for accept ride card
      } else if (!otpVerified) {
        bottomPadding = 400.0; // Height for OTP verification card
      }
    }

    // Add extra padding when polylines are visible
    if (state.polylines.isNotEmpty) {
      bottomPadding += 50.0;
      topPadding += 30.0;
    }

    // Add padding for stats summary when offline
    if (!state.isOnline && state.rideRequest == null) {
      bottomPadding = 220.0; // Height for stats summary card
    }

    return EdgeInsets.fromLTRB(0, topPadding, 0, bottomPadding);
  }

  Future<void> _fitToBounds(LatLng p1, LatLng p2, {double padding = 80}) async {
    if (!_mapController.isCompleted) return;
    final controller = await _mapController.future;

    final bounds = LatLngBounds(
      southwest: LatLng(
        p1.latitude < p2.latitude ? p1.latitude : p2.latitude,
        p1.longitude < p2.longitude ? p1.longitude : p2.longitude,
      ),
      northeast: LatLng(
        p1.latitude > p2.latitude ? p1.latitude : p2.latitude,
        p1.longitude > p2.longitude ? p1.longitude : p2.longitude,
      ),
    );

    await Future.delayed(const Duration(milliseconds: 200));
    controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, padding));
  }

  Future<void> _focusOnDriver(MapScreenState state, {double zoom = 16}) async {
    if (!_mapController.isCompleted) return;
    if (state.lat == null || state.lng == null) return;

    final controller = await _mapController.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(state.lat!, state.lng!),
          zoom: zoom,
          tilt: 45,
        ),
      ),
    );
  }

  /// Follow marker smoothly without changing zoom level
  Future<void> _followMarker(MapScreenState state) async {
    if (!_mapController.isCompleted) return;
    // Use animated position if available, otherwise use regular position
    final lat = state.animatedLat ?? state.lat;
    final lng = state.animatedLng ?? state.lng;
    if (lat == null || lng == null) return;

    final controller = await _mapController.future;
    // newLatLng preserves the current zoom level automatically
    controller.animateCamera(
      CameraUpdate.newLatLng(
        LatLng(lat, lng),
      ),
    );
  }

  void _openOtpDialog(MapScreenState state) {
    final ride = state.rideRequest;
    if (ride == null || ride["rideId"] == null || ride["driver_id"] == null) {
      AppToast.error(context, "Missing ride details. Please try again.");
      return;
    }

    final rideId = ride["rideId"] as String;
    final driverId = ride["driver_id"] as String;
    // final customerName = ride["consumerName"] ?? "N/A";

    setState(() {
      _isOtpDialogOpen = true;
    });

    showGeneralDialog(
      context: context,
      barrierLabel: "OTP",
      barrierDismissible: false,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (_, __, ___) {
        return WillPopScope(
          onWillPop: () async {
            // When system back is pressed, just close dialog
            Navigator.of(context).pop();
            return false;
          },
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,  // This is correct for background
              elevation: 0,  // Remove shadow for clean look
              title: const Text(
                "Verify OTP",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                  color: Colors.black87,  // Dark text color
                ),
              ),
              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_rounded,
                  color: Colors.black87,  // Dark icon color
                  size: 20,
                ),
                onPressed: () => Navigator.pop(context),
              ),
              systemOverlayStyle: SystemUiOverlayStyle.dark,  // Add this for status bar
            ),
            body: VerifyOtpDialogBody(
              rideId: rideId,
              driverId: driverId,
              customerName: (state.customerName != null && state.customerName!.isNotEmpty)
                  ? state.customerName!.trim().split(" ").first
                  : "N/A",
              onConfirm: (otp) {
                context.read<MapScreenBloc>().add(
                  VerifyOtp(otp, rideId, driverId),
                );
              },
            ),
          ),
        );
      },
    ).then((_) {
      if (mounted) {
        setState(() {
          _isOtpDialogOpen = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MapScreenBloc, MapScreenState>(
      listener: (context, state) async {
        final prev = _lastBlocState;
        _lastBlocState = state;

        // 1. Error message
        if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
          if (!mounted) return;
          AppToast.error(context, state.errorMessage!);
        }

        // 2. Initial/updated location
        if (state.lat != null &&
            state.lng != null &&
            (prev == null || prev.lat != state.lat || prev.lng != state.lng)) {
          if (!_isInitialLocationSet) {
            // Only focus on driver for the first location with fixed zoom
            await _focusOnDriver(state, zoom: 17);
            _isInitialLocationSet = true;
          } else {
            // Follow marker smoothly without changing zoom level
            await _followMarker(state);
          }
        }

        // 3. Publish success feedback (only when newly updated)
        if (state.lastPublishTime != null &&
            (prev == null || prev.lastPublishTime != state.lastPublishTime)) {
          if (!mounted) return;
          AppToast.success(
              context,
              state.lastPublishDetails ??
                  'Location updated at ${state.lastPublishTime}');
        }

        // 4. New ride request received
        if (prev?.rideRequest == null && state.rideRequest != null) {
          if (state.pickupLatLng != null && state.dropLatLng != null) {
            await _fitToBounds(state.pickupLatLng!, state.dropLatLng!);
          }
        }

        // 5. Ride accepted
        if (prev?.isRideRequestAccepted != true &&
            state.isRideRequestAccepted == true) {
          if (!mounted) return;
          AppToast.success(context, "Ride Accepted Successfully");

          if (state.lat != null &&
              state.lng != null &&
              state.pickupLatLng != null) {
            await _fitToBounds(
              LatLng(state.lat!, state.lng!),
              state.pickupLatLng!,
            );
          }
        }

        // 6. OTP verified
        if (prev?.isOtpVerified != true && state.isOtpVerified == true) {
          if (!mounted) return;

          if (_isOtpDialogOpen && Navigator.canPop(context)) {
            Navigator.of(context).pop();
          }

          AppToast.success(context, "Otp Verified Successfully, Ride Started");
          if (state.pickupLatLng != null && state.dropLatLng != null) {
            await _fitToBounds(state.pickupLatLng!, state.dropLatLng!);
          }
        }

        // 7. Ride cleared
        if (prev?.rideRequest != null && state.rideRequest == null) {
          await _focusOnDriver(state, zoom: 15);
        }
      },
      builder: (context, state) {
        final bloc = context.read<MapScreenBloc>();
        final isOnline = state.isOnline;
        final isProcessing = state.isProcessing;

        final statusSubtitle = state.isProcessing
            ? 'Updating status...'
            : (!isOnline
                ? 'You are currently offline'
                : 'You are available to accept rides');
        return Scaffold(
          appBar: _buildAppBar(
            context,
            !isOnline,
            statusSubtitle,
            bloc,
            isOnline,
            isProcessing,
          ),
          drawer: const DrawerProvider(),
          body: Stack(
            children: [
              (state.lat == null || state.lng == null)
                  ? _buildLoadingView()
                  : _buildGoogleMap(state),
              Positioned(
                top: 20,
                right: 20,
                child: _buildMapControls(context, state),
              ),
              if (!isOnline)
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: _buildStatsSummaryCard(),
                ),
              if (state.rideRequest != null)
                Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: _buildBottomCard(state)),
              if (state.rideRequest == null) const SizedBox.shrink()
            ],
          ),
        );
      },
    );
  }

  // ---------------- BOTTOM CARD: ACCEPT / OTP ----------------

  Widget _buildBottomCard(MapScreenState state) {
    if (state.rideRequest == null || state.isOtpVerified == true) {
      return const SizedBox.shrink();
    }
    return _buildAcceptRide(state);
  }

  // Widget buildVerifyOtpPopupDialog(
  //     BuildContext dialogContext, String rideId, String driverId) {
  //   return Container(
  //     width: double.infinity,
  //     constraints: const BoxConstraints(
  //       minHeight: 0,
  //       maxHeight: double.infinity,
  //     ),
  //     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
  //     decoration: const BoxDecoration(
  //       color: Colors.white,
  //     ),
  //     child: Column(
  //       mainAxisSize: MainAxisSize.min,
  //       crossAxisAlignment: CrossAxisAlignment.center,
  //       children: [
  //         const SizedBox(height: 20),
  //
  //         // Paper plane image
  //         Container(
  //           padding: const EdgeInsets.all(24),
  //           decoration: BoxDecoration(
  //             color: const Color(0xFF0993AC).withOpacity(0.08),
  //             shape: BoxShape.circle,
  //           ),
  //           child: Image.asset(
  //             "assets/images/paperPlane.png",
  //             height: 100,
  //             width: 100,
  //             fit: BoxFit.contain,
  //           ),
  //         ),
  //
  //         const SizedBox(height: 32),
  //
  //         // Title
  //         const Text(
  //           "Enter Verification Code",
  //           style: TextStyle(
  //             fontSize: 22,
  //             fontWeight: FontWeight.w700,
  //             color: Colors.black87,
  //           ),
  //         ),
  //
  //         const SizedBox(height: 12),
  //
  //         // Description
  //         Padding(
  //           padding: const EdgeInsets.symmetric(horizontal: 16),
  //           child: Text(
  //             "Please enter the 4-digit OTP shared by the customer to verify their ride",
  //             textAlign: TextAlign.center,
  //             style: TextStyle(
  //               fontSize: 14,
  //               color: Colors.black.withOpacity(0.55),
  //               height: 1.5,
  //             ),
  //           ),
  //         ),
  //
  //         const SizedBox(height: 40),
  //
  //         // OTP Boxes
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: List.generate(
  //             4,
  //                 (i) => Padding(
  //               padding: EdgeInsets.only(
  //                 left: i == 0 ? 0 : 8,
  //                 right: i == 3 ? 0 : 8,
  //               ),
  //               child: _buildSmallOtpBox(i),
  //             ),
  //           ),
  //         ),
  //
  //         const Spacer(),
  //
  //         // Confirm button
  //         GestureDetector(
  //           onTap: () {
  //             final otp = _otpValue;
  //             print("OTP ENTERED: $otp");
  //
  //             if (otp.length < 4) {
  //               AppToast.error(context, "Please enter a valid OTP");
  //               return;
  //             }
  //             context
  //                 .read<MapScreenBloc>()
  //                 .add(VerifyOtp(otp, rideId, driverId));
  //           },
  //           child: Container(
  //             width: double.infinity,
  //             height: 54,
  //             decoration: BoxDecoration(
  //               color: const Color(0xFF0993AC),
  //               borderRadius: BorderRadius.circular(16),
  //               boxShadow: [
  //                 BoxShadow(
  //                   color: const Color(0xFF0993AC).withOpacity(0.3),
  //                   blurRadius: 12,
  //                   offset: const Offset(0, 4),
  //                 ),
  //               ],
  //             ),
  //             child: const Center(
  //               child: Text(
  //                 "Confirm",
  //                 style: TextStyle(
  //                   color: Colors.white,
  //                   fontWeight: FontWeight.w600,
  //                   fontSize: 16,
  //                   letterSpacing: 0.5,
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  //
  //
  // Widget _buildSmallOtpBox(int index) {
  //   final hasFocus = _otpFocusNodes[index].hasFocus;
  //   final hasValue = _otpControllers[index].text.isNotEmpty;
  //   return Container(
  //     width: 44,
  //     height: 48,
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(12),
  //       border: Border.all(
  //         color: hasFocus
  //             ? const Color(0xFF0993AC)
  //             : hasValue ? const Color(0xFF0993AC).withOpacity(0.5) : Colors.grey.withOpacity(0.3),
  //         width: hasFocus ? 2.5 : 1.5,
  //       ),
  //       boxShadow: [
  //         if (hasFocus)
  //           BoxShadow(
  //             color: const Color(0xFF0993AC).withOpacity(0.15),
  //             blurRadius: 8,
  //             offset: const Offset(0, 2),
  //           )
  //         else
  //           BoxShadow(
  //             color: Colors.black.withOpacity(0.04),
  //             blurRadius: 4,
  //             offset: const Offset(0, 2),
  //           )
  //       ],
  //     ),
  //     child: TextField(
  //       controller: _otpControllers[index],
  //       focusNode: _otpFocusNodes[index],
  //       keyboardType: TextInputType.number,
  //       textAlign: TextAlign.center,
  //       style: const TextStyle(
  //         fontSize: 20,
  //         fontWeight: FontWeight.bold,
  //       ),
  //       maxLength: 1,
  //       decoration: const InputDecoration(
  //         counterText: "",
  //         border: InputBorder.none,
  //       ),
  //
  //       onChanged: (value) => _onOtpChanged(index, value),
  //       inputFormatters: [
  //         FilteringTextInputFormatter.digitsOnly,
  //         LengthLimitingTextInputFormatter(1),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildAcceptRide(MapScreenState state) {
    final data = state.rideRequest!;

    final fare = data["estimated_fare"]?.toString() ?? "--";
    final vehicleType = data["vehicle_type"] ?? "N/A";
    final vehicleId = data["vehicle_id"] ?? "N/A";
    final pickupAddress = data["pickupAddress"] ?? "Resolving address…";
    final dropAddress = data["dropAddress"] ?? "Resolving address…";

    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "₹ $fare",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 32.5,
                      color: Colors.black.withOpacity(0.85),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.directions_car,
                        size: 16,
                        color: Colors.black87,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "$vehicleType  |  $vehicleId",
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Divider(
                    color: Colors.grey.withOpacity(0.5),
                    height: 2,
                    thickness: 0.5,
                  )
                ],
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      const Icon(Icons.circle, size: 12, color: Colors.green),
                      Container(
                        height: 55,
                        width: 2,
                        color: Colors.black,
                      ),
                      const Icon(Icons.square, size: 12, color: Colors.red),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Pickup",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.black.withOpacity(0.8),
                          ),
                        ),
                        Text(
                          pickupAddress,
                          style: const TextStyle(
                              fontSize: 13, color: Colors.black54),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Dropoff",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.black.withOpacity(0.8),
                          ),
                        ),
                        Text(
                          dropAddress,
                          style: const TextStyle(
                              fontSize: 13, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              state.isRideRequestAccepted == false
                  ? SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF167489),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          if (data["rideId"] == null ||
                              data["driver_id"] == null) {
                            AppToast.error(
                              context,
                              "Unable to accept ride. Missing ride details.",
                            );
                            return;
                          }

                          _audioPlayer.stop(); // stop ringtone
                          context.read<MapScreenBloc>().add(
                                AcceptRideRequest(
                                  data["rideId"],
                                  data["driver_id"],
                                ),
                              );
                        },
                        child: const Text(
                          "Accept",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    )
                  : SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF167489),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          _openOtpDialog(state);
                        },
                        child: const Text(
                          "Verify OTP",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
            ],
          ),
        ),

        // CLOSE BUTTON
        Positioned(
          right: 26,
          top: 20,
          child: GestureDetector(
            onTap: () {
              _audioPlayer.stop(); // stop ringtone
              context.read<MapScreenBloc>().add(ClearRide());
            },
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                color: Colors.grey.shade200,
              ),
              child: const Icon(
                Icons.close,
                size: 18,
                color: Colors.black87,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------- MAP + CONTROLS ----------------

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

  Widget _buildGoogleMap(MapScreenState state) {
    final hasLocation = state.lat != null && state.lng != null;
    final initialCameraPosition = hasLocation
        ? CameraPosition(
            target: LatLng(state.lat!, state.lng!),
            zoom: 15,
          )
        : const CameraPosition(
            target: LatLng(37.42796133580664, -122.085749655962),
            zoom: 15,
          );

    return GoogleMap(
      zoomControlsEnabled: false,
      mapType: MapType.normal,
      initialCameraPosition: initialCameraPosition,
      markers: _buildMarkers(state),
      polylines: state.polylines,
      padding: _getMapPadding(state),
      myLocationEnabled: false,
      myLocationButtonEnabled: false,
      onMapCreated: (GoogleMapController controller) async {
        if (!_mapController.isCompleted) {
          _mapController.complete(controller);
        }

        if (hasLocation) {
          await _focusOnDriver(state, zoom: 17);
        }
      },
    );
  }

  Widget _buildMapControls(BuildContext context, MapScreenState state) {
    return Column(
      children: [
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
              if (state.lat == null || state.lng == null) {
                AppToast.error(
                    context, "Current location is not available yet.");
                return;
              }
              if (_mapController.isCompleted) {
                final controller = await _mapController.future;
                controller.animateCamera(
                  CameraUpdate.newLatLngZoom(
                    LatLng(state.lat!, state.lng!),
                    15,
                  ),
                );
              }
            },
          ),
        ),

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
            ? [
                const Color(0xFF00C853),
                const Color(0xFF009624)
              ] // Green gradient
            : [
                const Color(0xFFFF3B30),
                const Color(0xFFD50000)
              ]; // Red gradient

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
              color: (isOffline ? Colors.greenAccent : Colors.redAccent)
                  .withOpacity(0.4),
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

  // ---------------- OFFLINE SUMMARY CARD ----------------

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

          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                _buildSummaryItem(
                  icon: Icons.delivery_dining,
                  value: '64',
                  label: AppLocalizations.of(context)!.orders ?? 'Orders',
                ),
                _buildDivider(),
                _buildSummaryItem(
                  icon: Icons.directions_car,
                  value: '68 km',
                  label: AppLocalizations.of(context)!.ride ?? 'Ride',
                ),
                _buildDivider(),
                _buildSummaryItem(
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

  Widget _buildSummaryItem({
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
