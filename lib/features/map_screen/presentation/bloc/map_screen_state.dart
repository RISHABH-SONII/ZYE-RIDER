import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreenState extends Equatable {
  final bool isOnline;
  final double? lat;
  final double? lng;
  final double? bearing;
  
  // Animated values for smooth marker movement
  final double? animatedLat;
  final double? animatedLng;
  final double? animatedBearing;

  final bool isProcessing;
  final String? errorMessage;
  final DateTime? lastPublishTime;
  final String? lastPublishDetails;

  final bool? isRideRequestAccepted;
  final bool? isOtpVerified;

  // NEW: ride + map state
  final Map<String, dynamic>? rideRequest;
  final LatLng? pickupLatLng;
  final LatLng? dropLatLng;
  final Set<Polyline> polylines;
  final Set<Marker> markers;
  final String? customerName;


  const MapScreenState({
    this.isOnline = false,
    this.lat,
    this.lng,
    this.bearing,
    this.animatedLat,
    this.animatedLng,
    this.animatedBearing,
    this.isProcessing = false,
    this.errorMessage,
    this.lastPublishTime,
    this.lastPublishDetails,
    this.isRideRequestAccepted = false,
    this.isOtpVerified = false,
    this.rideRequest,
    this.pickupLatLng,
    this.dropLatLng,
    this.polylines = const {},
    this.markers = const {},
    this.customerName
  });

  MapScreenState copyWith({
    bool? isOnline,
    double? lat,
    double? lng,
    double? bearing,
    double? animatedLat,
    double? animatedLng,
    double? animatedBearing,
    bool? isProcessing,
    String? errorMessage,
    bool clearErrorMessage = false,
    DateTime? lastPublishTime,
    bool resetPublishTime = false,
    String? lastPublishDetails,
    bool resetPublishDetails = false,
    bool? isRideRequestAccepted,
    bool? isOtpVerified,
    Map<String, dynamic>? rideRequest,
    bool clearRideRequest = false,
    LatLng? pickupLatLng,
    bool clearPickup = false,
    LatLng? dropLatLng,
    bool clearDrop = false,
    Set<Polyline>? polylines,
    bool clearPolylines = false,
    Set<Marker>? markers,
    bool clearMarkers = false,
    String? customerName
  }) {
    return MapScreenState(
      isOnline: isOnline ?? this.isOnline,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      bearing: bearing ?? this.bearing,
      animatedLat: animatedLat ?? this.animatedLat,
      animatedLng: animatedLng ?? this.animatedLng,
      animatedBearing: animatedBearing ?? this.animatedBearing,
      isProcessing: isProcessing ?? this.isProcessing,
      errorMessage: clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
      lastPublishTime: resetPublishTime ? null : (lastPublishTime ?? this.lastPublishTime),
      lastPublishDetails: resetPublishDetails ? null : (lastPublishDetails ?? this.lastPublishDetails),
      isRideRequestAccepted: isRideRequestAccepted ?? this.isRideRequestAccepted,
      isOtpVerified: isOtpVerified ?? this.isOtpVerified,
      rideRequest: clearRideRequest ? null : (rideRequest ?? this.rideRequest),
      pickupLatLng: clearPickup ? null : (pickupLatLng ?? this.pickupLatLng),
      dropLatLng: clearDrop ? null : (dropLatLng ?? this.dropLatLng),
      polylines: clearPolylines ? {} : (polylines ?? this.polylines),
      markers: clearMarkers ? {} : (markers ?? this.markers),
      customerName: (customerName ?? this.customerName),
    );
  }

  @override
  List<Object?> get props => [
        isOnline,
        lat,
        lng,
        bearing,
        animatedLat,
        animatedLng,
        animatedBearing,
        isProcessing,
        errorMessage,
        lastPublishTime,
        lastPublishDetails,
        isRideRequestAccepted,
        isOtpVerified,
        rideRequest,
        pickupLatLng,
        dropLatLng,
        polylines,
        markers,
        customerName
      ];
}