
import 'package:equatable/equatable.dart';

abstract class MapScreenEvent extends Equatable {
  const MapScreenEvent();

  @override
  List<Object?> get props => [];
}

class ToggleDriverOnline extends MapScreenEvent {}

class LocationUpdated extends MapScreenEvent {
  final double lat;
  final double lng;
  final String driverID;
  final String vehicleId;
  final DateTime timestamp;

  const LocationUpdated(
      this.lat, this.lng, this.driverID, this.vehicleId, this.timestamp);

  @override
  List<Object?> get props => [lat, lng, driverID, vehicleId, timestamp];
}