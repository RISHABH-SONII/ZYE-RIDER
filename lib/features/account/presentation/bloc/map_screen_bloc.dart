import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:zye_rides/features/account/presentation/bloc/map_screen_event.dart';
import 'package:zye_rides/features/account/presentation/bloc/map_screen_state.dart';
import '../../../../core/helpers/shared_pref_helper/shared_pref_helper.dart';
import '../../../../core/services/mqtt_service.dart';

class MapScreenBloc extends Bloc<MapScreenEvent, MapScreenState> {
  final MqttService mqttService;
  StreamSubscription<Position>? _locationSub;
  String? _driverIdentifier;
  String? _driverVehicleId;

  MapScreenBloc({
    required this.mqttService,
  }) : super(const MapScreenState()) {
    on<ToggleDriverOnline>(_onToggleOnline);
    on<LocationUpdated>(_onLocationUpdated);
  }

  /// Toggle driver online/offline — only MQTT + location now
  Future<void> _onToggleOnline(
      ToggleDriverOnline event, Emitter<MapScreenState> emit) async {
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
      final locationError =
          await _startLocationStream(driverIdentifier, _driverVehicleId!);
      if (locationError != null) {
        mqttService.disconnect();
        emit(state.copyWith(
          isProcessing: false,
          errorMessage: locationError,
        ));
        return;
      }
      emit(state.copyWith(isOnline: true, isProcessing: false));
    } else {
      await _stopLocationStream();
      mqttService.disconnect();
      _driverIdentifier = null;
      _driverVehicleId = null;
      emit(state.copyWith(isOnline: false, isProcessing: false));
    }
  }

  /// Start streaming location updates
  Future<String?> _startLocationStream(
      String driverIdentifier, String vehicleId) async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('⚠️ Location services are disabled.');
      return 'Location services are disabled on this device.';
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('🚫 Location permissions denied.');
        return 'Location access is required to go online.';
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print('❌ Location permissions permanently denied.');
      return 'Location permissions are permanently denied for this app.';
    }

    await _locationSub?.cancel();

    try {
      final initialPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );
      add(LocationUpdated(
        initialPosition.latitude,
        initialPosition.longitude,
        driverIdentifier,
        vehicleId,
        initialPosition.timestamp ?? DateTime.now(),
      ));
    } catch (e) {
      print('⚠️ Failed to fetch initial location: $e');
    }

    _locationSub = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 10,
      ),
    ).listen(
      (pos) {
        add(LocationUpdated(
          pos.latitude,
          pos.longitude,
          driverIdentifier,
          vehicleId,
          pos.timestamp ?? DateTime.now(),
        ));
      },
      onError: (error) {
        print('⚠️ Location stream error: $error');
      },
    );

    return null;
  }

  /// Stop location stream
  Future<void> _stopLocationStream() async {
    await _locationSub?.cancel();
    _locationSub = null;
  }

  /// Publish each location update to MQTT broker
  void _onLocationUpdated(
      LocationUpdated event, Emitter<MapScreenState> emit) {
    final publishDetails = mqttService.sendLocation(
      event.lat,
      event.lng,
      event.driverID,
      vehicleId: event.vehicleId,
      timestamp: event.timestamp,
    );
    if (publishDetails == null) {
      print('⚠️ MQTT publish skipped (disconnected).');
    }
    emit(
      state.copyWith(
        lat: event.lat,
        lng: event.lng,
        lastPublishTime: DateTime.now(),
        lastPublishDetails: publishDetails,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _stopLocationStream();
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
