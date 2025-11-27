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

  MapScreenBloc({
    required this.mqttService,
  }) : super(const MapScreenState()) {
    on<ToggleDriverOnline>(_onToggleOnline);
    on<LocationUpdated>(_onLocationUpdated);
  }

  /// Toggle driver online/offline — only MQTT + location now
  Future<void> _onToggleOnline(
      ToggleDriverOnline event, Emitter<MapScreenState> emit) async {
    if (!state.isOnline) {
      // 🟢 Go Online: connect + start location
      print("Toggle ${state.isOnline}");
      await mqttService.connect();
      await _startLocationStream();
      emit(state.copyWith(isOnline: true));
    } else {
      // 🔴 Go Offline: stop everything
      await _stopLocationStream();
      mqttService.disconnect();
      emit(state.copyWith(isOnline: false));
    }
  }

  /// Start streaming location updates
  Future<void> _startLocationStream() async {
   final driverID = await SharedPrefHelper.getUserProfileID();
    await Geolocator.requestPermission();
    _locationSub = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 10,
      ),
    ).listen((pos) {
      add(LocationUpdated(pos.latitude, pos.longitude,driverID));
    });
  }

  /// Stop location stream
  Future<void> _stopLocationStream() async {
    await _locationSub?.cancel();
    _locationSub = null;
  }

  /// Publish each location update to MQTT broker
  void _onLocationUpdated(
      LocationUpdated event, Emitter<MapScreenState> emit) {
    print("Location Update : ${state.lat} _ ${state.lng}");
    mqttService.sendLocation(event.lat, event.lng, event.driverID);
    emit(state.copyWith(lat: event.lat, lng: event.lng));
  }

  @override
  Future<void> close() async {
    await _stopLocationStream();
    mqttService.disconnect();
    return super.close();
  }
}
