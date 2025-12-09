import 'dart:async';
import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:zye_rides/core/constants/api_endpoints.dart';
import 'package:zye_rides/core/helpers/helper.dart';
import 'package:zye_rides/core/helpers/map_utils.dart';
import 'package:zye_rides/core/widgets/app_toast.dart';
import 'package:zye_rides/features/map_screen/presentation/bloc/map_screen_event.dart';
import 'package:zye_rides/features/map_screen/presentation/bloc/map_screen_state.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/services/mqtt_service.dart';
import 'package:http/http.dart' as http;

class MapScreenBloc extends Bloc<MapScreenEvent, MapScreenState> {
  final MqttService mqttService;
  StreamSubscription<Position>? _locationSub;
  StreamSubscription<Position>?
      _localLocationSub; // Always active for marker updates
  String? _driverIdentifier;
  String? _driverVehicleId;

  // Animation state for smooth marker movement
  Timer? _animationTimer;
  double? _startLat;
  double? _startLng;
  double? _startBearing;
  double? _targetLat;
  double? _targetLng;
  double? _targetBearing;
  DateTime? _animationStartTime;
  static const Duration _animationDuration = Duration(milliseconds: 1000);

  MapScreenBloc({
    required this.mqttService,
  }) : super(const MapScreenState()) {
    on<FetchInitialLocation>(_onFetchInitialLocation);
    on<ToggleDriverOnline>(_onToggleOnline);
    on<LocationUpdated>(_onLocationUpdated);
    on<AcceptRideRequest>(_onAcceptRideRequest);
    on<GetStatus>(_onGetStatus);
    on<VerifyOtp>(_onVerifyOtp);
    on<RideRequestReceived>(_onRideRequestReceived);
    on<ClearRide>(_onClearRide);
    on<AnimationUpdateEvent>(_onAnimationUpdate);
    on<EndRideRequest>(_onEndRideRequest);
  }

  // ---------------- INITIAL LOCATION ----------------

  Future<void> _onFetchInitialLocation(
    FetchInitialLocation event,
    Emitter<MapScreenState> emit,
  ) async {
    try {
      final granted = await Helper.checkPermissions();
      if (!granted) {
        emit(
          state.copyWith(
            errorMessage:
                "Location permission is required to show your current position.",
          ),
        );
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );

      emit(state.copyWith(
        lat: position.latitude,
        lng: position.longitude,
        bearing: position.heading,
        animatedLat: position.latitude,
        animatedLng: position.longitude,
        animatedBearing: position.heading,
        clearErrorMessage: true,
      ));

      // Start local location stream for marker updates (always active)
      _startLocalLocationStream();
    } catch (e) {
      emit(state.copyWith(
          errorMessage: "Unable to get current location. Please try again."));
    }
  }

  // ---------------- ONLINE / OFFLINE TOGGLE ----------------

  Future<void> _onToggleOnline(
    ToggleDriverOnline event,
    Emitter<MapScreenState> emit,
  ) async {
    if (state.isProcessing) {
      return;
    }

    emit(state.copyWith(isProcessing: true, clearErrorMessage: true));

    if (!state.isOnline) {
      final driverIdentifier = await _resolveDriverIdentifier();
      if (driverIdentifier == null) {
        emit(state.copyWith(
          isProcessing: false,
          errorMessage: 'Driver profile missing. Please log in again.',
        ));
        return;
      }

      _driverIdentifier = driverIdentifier;
      _driverVehicleId = await _resolveVehicleId();

      final connected = await mqttService.connect(driverIdentifier);
      if (!connected) {
        emit(state.copyWith(
          isProcessing: false,
          errorMessage: 'Unable to connect to live tracking.',
        ));
        return;
      }

      // SEND INITIAL LOCATION TO MQTT IMMEDIATELY
      if (state.lat != null && state.lng != null) {
        mqttService.sendLocation(
          state.lat!,
          state.lng!,
          driverIdentifier,
          vehicleId: _driverVehicleId ?? "",
          timestamp: DateTime.now(),
          rideId: state.rideRequest?["rideId"],
        );
      }

      // Ensure local location stream is running (for marker updates)
      // It should already be running from initial location fetch, but check anyway
      if (_localLocationSub == null) {
        await _startLocalLocationStream();
      }

      emit(state.copyWith(isOnline: true, isProcessing: false));
    } else {
      // Stop MQTT-specific stream (if any)
      await _stopLocationStream();
      mqttService.disconnect();
      _driverIdentifier = null;
      _driverVehicleId = null;
      // Keep local location stream running for marker updates
      emit(state.copyWith(isOnline: false, isProcessing: false));
    }
  }

  /// Stop location stream (MQTT-specific)
  Future<void> _stopLocationStream() async {
    await _locationSub?.cancel();
    _locationSub = null;
  }

  /// Start local location stream for marker updates (always active, regardless of online/offline)
  Future<void> _startLocalLocationStream() async {
    // Cancel existing stream if any
    await _localLocationSub?.cancel();

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('⚠️ Location services are disabled');
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('⚠️ Location permission denied');
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print('⚠️ Location permission permanently denied');
      return;
    }

    try {
      _localLocationSub = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
          distanceFilter: 5, // Smaller filter for smoother marker movement
        ),
      ).listen(
        (pos) {
          // Always update marker position locally
          add(LocationUpdated(
            pos.latitude,
            pos.longitude,
            pos.heading,
            _driverIdentifier ?? '',
            _driverVehicleId ?? '',
            pos.timestamp ?? DateTime.now(),
            state.rideRequest?["rideId"],
          ));
        },
        onError: (error) {
          print('⚠️ Local location stream error: $error');
        },
      );
    } catch (e) {
      print('⚠️ Failed to start local location stream: $e');
    }
  }

  /// Stop local location stream
  Future<void> _stopLocalLocationStream() async {
    await _localLocationSub?.cancel();
    _localLocationSub = null;
  }

  // ---------------- LOCATION UPDATE → MQTT (if online) + MARKER UPDATE (always) ----------------

  void _onLocationUpdated(
    LocationUpdated event,
    Emitter<MapScreenState> emit,
  ) {
    String? publishDetails;

    // Only publish to MQTT if online and driver identifier is available
    if (state.isOnline && event.driverID.isNotEmpty) {
      publishDetails = mqttService.sendLocation(
          event.lat, event.lng, event.driverID,
          vehicleId: event.vehicleId,
          timestamp: event.timestamp,
          rideId: event.rideId);
    }

    // Start smooth animation to new position
    _startAnimation(
      targetLat: event.lat,
      targetLng: event.lng,
      targetBearing: event.bearing,
      emit: emit,
    );

    // Always update target position (regardless of online/offline status)
    emit(
      state.copyWith(
        lat: event.lat,
        lng: event.lng,
        bearing: event.bearing,
        lastPublishTime:
            state.isOnline ? DateTime.now() : state.lastPublishTime,
        lastPublishDetails: publishDetails ?? state.lastPublishDetails,
      ),
    );
  }

  /// Start smooth animation from current position to target
  void _startAnimation({
    required double targetLat,
    required double targetLng,
    required double targetBearing,
    required Emitter<MapScreenState> emit,
  }) {
    // Cancel existing animation
    _animationTimer?.cancel();

    // Get current animated position (or use target if first time)
    final currentLat = state.animatedLat ?? targetLat;
    final currentLng = state.animatedLng ?? targetLng;
    final currentBearing = state.animatedBearing ?? targetBearing;

    // Skip if already at target
    if ((currentLat - targetLat).abs() < 0.00001 &&
        (currentLng - targetLng).abs() < 0.00001) {
      emit(state.copyWith(
        animatedLat: targetLat,
        animatedLng: targetLng,
        animatedBearing: targetBearing,
      ));
      return;
    }

    // Set animation start and target
    _startLat = currentLat;
    _startLng = currentLng;
    _startBearing = currentBearing;
    _targetLat = targetLat;
    _targetLng = targetLng;

    // Calculate bearing difference (shortest path)
    double bearingDiff = targetBearing - currentBearing;
    if (bearingDiff > 180) {
      bearingDiff -= 360;
    } else if (bearingDiff < -180) {
      bearingDiff += 360;
    }
    _targetBearing = currentBearing + bearingDiff;

    _animationStartTime = DateTime.now();

    // Start animation timer (60 FPS for smooth movement)
    _animationTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      final elapsed = DateTime.now().difference(_animationStartTime!);
      final progress =
          (elapsed.inMilliseconds / _animationDuration.inMilliseconds)
              .clamp(0.0, 1.0);

      // Use easeInOut curve
      final easedProgress = _easeInOut(progress);

      // Interpolate position
      final animatedLat =
          _startLat! + (_targetLat! - _startLat!) * easedProgress;
      final animatedLng =
          _startLng! + (_targetLng! - _startLng!) * easedProgress;
      final animatedBearing = (_startBearing! +
              (_targetBearing! - _startBearing!) * easedProgress) %
          360;

      // Dispatch event to update state
      add(AnimationUpdateEvent(
        state.copyWith(
          animatedLat: animatedLat,
          animatedLng: animatedLng,
          animatedBearing: animatedBearing,
        ),
      ));

      // Stop timer when animation completes
      if (progress >= 1.0) {
        timer.cancel();
        _animationTimer = null;
      }
    });
  }

  /// Ease in-out curve function
  double _easeInOut(double t) {
    return t < 0.5 ? 2 * t * t : -1 + (4 - 2 * t) * t;
  }

  // ---------------- ACCEPT RIDE ----------------

  Future<void> _onAcceptRideRequest(
    AcceptRideRequest event,
    Emitter<MapScreenState> emit,
  ) async {
    try {
      final token = await SharedPrefHelper.getAuthToken(); // or Auth token
      if (token == null || token.isEmpty) {
        emit(
          state.copyWith(
            isRideRequestAccepted: false,
            errorMessage: "Session expired. Please log in again.",
          ),
        );
        return;
      }
      final response = await http.post(
        Uri.parse(ApiEndpoints.acceptRide),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          "rideId": event.rideId,
          "driverId": event.driverId,
          "accepted": true,
        }),
      );

      print("ACCEPT RIDE RESPONSE: ${response.statusCode}");
      print("BODY: ${response.body}");

      final decodedJson = jsonDecode(response.body);

      final driverAccepted = decodedJson["driver_accepted"] == true ||
          decodedJson["accepted"] == true;

      if ((response.statusCode == 200 || response.statusCode == 202) &&
          driverAccepted) {
        RouteResult? routeResult;
        if (state.lat != null &&
            state.lng != null &&
            state.pickupLatLng != null) {
          final start = LatLng(state.lat!, state.lng!);
          routeResult = await MapUtils.buildRoutePolyline(
            start,
            state.pickupLatLng!,
            false,
          );
        }

        emit(
          state.copyWith(
            isRideRequestAccepted: true,
            polylines: routeResult?.polylines ?? state.polylines,
            markers: routeResult?.markers ?? state.markers,
            clearErrorMessage: true,
          ),
        );

        add((GetStatus(event.rideId)));
      } else {
        emit(
          state.copyWith(
            isRideRequestAccepted: false,
            errorMessage: decodedJson["error"] ??
                "Failed to accept ride. Please try again.",
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(
          isRideRequestAccepted: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onGetStatus(
      GetStatus event, Emitter<MapScreenState> emit) async {
    final rideId = event.rideId;

    emit(state.copyWith(isProcessing: true, errorMessage: null));

    try {
      final url =
          Uri.parse("https://conv.zye.one/zye/ride/v1/cab/$rideId/status");

      final token = await SharedPrefHelper.getAuthToken(); // your stored token

      final response = await http.get(
        url,
        headers: {
          "accept": "application/json",
          "Authorization": "Bearer $token",
          "X-Request-Id": "trace-${DateTime.now().millisecondsSinceEpoch}",
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Example structure – adjust based on actual API return
        // final rideStatus = data["status"];
        // final isStarted = data["isStarted"] ?? false;
        // final isCompleted = data["isCompleted"] ?? false;
        final customerName = data["consumerDetails"]["name"];

        emit(state.copyWith(
          // rideStatus: rideStatus,
          // isRideStarted: isStarted,
          // isRideCompleted: isCompleted,
          isProcessing: false,
          customerName: customerName,
        ));

        return;
      } else {
        emit(state.copyWith(
          isProcessing: false,
          errorMessage:
              "Failed to get ride status (${response.statusCode}). Try again.",
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        isProcessing: false,
        errorMessage: "Unable to get ride status: $e",
      ));
    }
  }

  Future<void> _onVerifyOtp(
    VerifyOtp event,
    Emitter<MapScreenState> emit,
  ) async {
    final otp = event.otp;
    final driverId = event.driverId;
    final rideId = event.rideId;

    try {
      final token = await SharedPrefHelper.getAuthToken();
      if (token == null || token.isEmpty) {
        emit(
          state.copyWith(
              errorMessage: "Login session expired. Please log in again.",
              isOtpVerified: false),
        );
        return;
      }

      final response = await http.post(
        Uri.parse(ApiEndpoints.verifyOtp(rideId, driverId, otp)),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      final decodedJson = jsonDecode(response.body);
      if (response.statusCode == 200 &&
          decodedJson["status"] == "OTP verified. Ride started.") {
        RouteResult? routeResult;
        if (state.pickupLatLng != null && state.dropLatLng != null) {
          routeResult = await MapUtils.buildRoutePolyline(
            state.pickupLatLng!,
            state.dropLatLng!,
            true,
          );
        }
        emit(
          state.copyWith(
            isOtpVerified: true,
            polylines: routeResult?.polylines ?? state.polylines,
            markers: routeResult?.markers ?? state.markers,
            clearErrorMessage: true,
            isEndRideEnable: true,
          ),
        );
      } else {
        emit(state.copyWith(clearErrorMessage: true));
        emit(
          state.copyWith(
            errorMessage: decodedJson["error"] ??
                "OTP verification failed. Please retry.",
            isOtpVerified: false,
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), isOtpVerified: false));
    }
  }

// ---------------- RIDE REQUEST RECEIVED ----------------

  Future<void> _onRideRequestReceived(
    RideRequestReceived event,
    Emitter<MapScreenState> emit,
  ) async {
    try {
      final raw = event.data;

      final pickupLatLng = Helper.parseLocation(raw["pickupLocation"]);
      final dropLatLng = Helper.parseLocation(raw["dropoffLocation"]);

      final pickupAddress = await Helper.getAddress(pickupLatLng);
      final dropAddress = await Helper.getAddress(dropLatLng);

      final rideWithAddress = {
        ...raw,
        "pickupAddress": pickupAddress,
        "dropAddress": dropAddress,
      };

      // Build route between pickup and drop
      final routeResult =
          await MapUtils.buildRoutePolyline(pickupLatLng, dropLatLng, true);

      SharedPrefHelper.saveRideData(rideWithAddress);

      emit(
        state.copyWith(
          rideRequest: rideWithAddress,
          pickupLatLng: pickupLatLng,
          dropLatLng: dropLatLng,
          polylines: routeResult.polylines,
          markers: routeResult.markers,
          isRideRequestAccepted: false,
          isOtpVerified: false,
          clearErrorMessage: true,
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: "Failed to process ride request."));
    }
  }

// ---------------- CLEAR RIDE ----------------

  void _onClearRide(
    ClearRide event,
    Emitter<MapScreenState> emit,
  ) {
    emit(
      state.copyWith(
        clearRideRequest: true,
        clearPickup: true,
        clearDrop: true,
        clearPolylines: true,
        clearMarkers: true,
        isRideRequestAccepted: false,
        isOtpVerified: false,
        isEndRideEnable: false,
      ),
    );
  }

  Future<void> _onEndRideRequest(
      EndRideRequest event,
      Emitter<MapScreenState> emit,
      ) async {
    try {
      emit(state.copyWith(isProcessing: true));

      final token = await SharedPrefHelper.getAuthToken();

      if (event.rideId == null || event.driverId == null) {
        AppToast.error(event.context, "Ride Id or Driver Id is missing");
        emit(state.copyWith(isProcessing: false));
        return;
      }

      final url = ApiEndpoints.endRide(event.rideId!, event.driverId!);

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("End Ride Response: ${response.statusCode}");
      print("End Ride Body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        AppToast.success(event.context, "Ride Ended Successfully");

        // Clear saved ride info
        SharedPrefHelper.clearRideData();

        // Clear UI ride state
        emit(state.initialDriverState(
          lat: state.lat!,
          lng: state.lng!,
          bearing: state.bearing!,
        ));
        return;
      }

      // Handle error response
      AppToast.error(
        event.context,
        "Unable to end ride. Code: ${response.statusCode}",
      );
    } catch (e) {
      print("End Ride Error: $e");
      AppToast.error(event.context, "Something went wrong. Please try again.");
    } finally {
      emit(state.copyWith(isProcessing: false));
    }
  }


// ---------------- HELPERS ----------------

  /// Handle animation update events
  void _onAnimationUpdate(
    AnimationUpdateEvent event,
    Emitter<MapScreenState> emit,
  ) {
    emit(event.newState);
  }

  @override
  Future<void> close() async {
    _animationTimer?.cancel();
    await _stopLocationStream();
    await _stopLocalLocationStream();
    mqttService.disconnect();
    return super.close();
  }

  Future<String?> _resolveDriverIdentifier() async {
    final id = await SharedPrefHelper.getUserProfileID();
    if (id.isNotEmpty) {
      return _sanitizeIdentifier(id);
    }

    final mobile = await SharedPrefHelper.getUserMobile();
    if (mobile.isNotEmpty) {
      return _sanitizeIdentifier(mobile);
    }

    final name = await SharedPrefHelper.getUserName();
    if (name.isNotEmpty) {
      return _sanitizeIdentifier(name);
    }

    return null;
  }

  String _sanitizeIdentifier(String raw) {
    return raw
        .trim()
        .replaceAll(RegExp(r'\s+'), '_')
        .replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '')
        .toLowerCase();
  }

  Future<String> _resolveVehicleId() async {
    final storedVehicleId = await SharedPrefHelper.getVehicleId();
    if (storedVehicleId.isNotEmpty) {
      return storedVehicleId;
    }
    return '';
  }
}
