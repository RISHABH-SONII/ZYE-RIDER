
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

import 'map_screen_state.dart';

abstract class MapScreenEvent extends Equatable {
  const MapScreenEvent();

  @override
  List<Object?> get props => [];
}

class FetchInitialLocation extends MapScreenEvent {}

class ToggleDriverOnline extends MapScreenEvent {}

class LocationUpdated extends MapScreenEvent {
  final double lat;
  final double lng;
  final double bearing;
  final String driverID;
  final String vehicleId;
  final DateTime timestamp;
  final String? rideId;


  const LocationUpdated(
      this.lat,
      this.lng,
      this.bearing,
      this.driverID,
      this.vehicleId,
      this.timestamp,
      this.rideId
      );

  @override
  List<Object?> get props => [lat, lng, bearing, driverID, vehicleId, timestamp,rideId];
}

class RideRequestReceived extends MapScreenEvent {
  final Map<String, dynamic> data;

  const RideRequestReceived(this.data);

  @override
  List<Object?> get props => [data];
}

class ClearRide extends MapScreenEvent {}

class AcceptRideRequest extends MapScreenEvent {
  final String rideId;
  final String driverId;

  const AcceptRideRequest(this.rideId, this.driverId);

  @override
  List<Object?> get props => [rideId, driverId];
}

class GetStatus extends MapScreenEvent {
  final String rideId;

  const GetStatus(this.rideId);

  @override
  List<Object?> get props => [rideId];
}

class VerifyOtp extends MapScreenEvent {
  final String otp;
  final String rideId;
  final String driverId;

  const VerifyOtp(this.otp, this.rideId, this.driverId);

  @override
  List<Object?> get props => [otp, rideId, driverId];
}

class AnimationUpdateEvent extends MapScreenEvent {
  final MapScreenState newState;

  const AnimationUpdateEvent(this.newState);

  @override
  List<Object?> get props => [newState];
}

class EndRideRequest extends MapScreenEvent {
  final String? rideId;
  final String? driverId;
  final BuildContext context;

  const EndRideRequest(this.rideId, this.driverId, this.context);

  @override
  List<Object?> get props => [rideId,driverId, context];
}

