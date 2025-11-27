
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

  const LocationUpdated(this.lat, this.lng,this.driverID);

  @override
  List<Object?> get props => [lat, lng, driverID];
}