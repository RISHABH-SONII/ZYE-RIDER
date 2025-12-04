import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:zye_rides/core/services/location_publisher.dart';

class DriverService {
  final LocationPublisher _locationPublisher = LocationPublisher();
  bool _isDriverOnline = false; // Added availability state
  final String _brokerAddress = 'YOUR_BROKER_ADDRESS';
  final String _clientId = 'YOUR_CLIENT_ID';
  final String _username = 'YOUR_USERNAME';
  final String _password = 'YOUR_PASSWORD';

  Future<void> setDriverAvailability(bool isOnline, String driverId) async {
    _isDriverOnline = isOnline;
    if (_isDriverOnline) {
      await _locationPublisher.startTracking(
          driverId, _brokerAddress, _clientId, _username, _password);
      if (kDebugMode) {
        print(
            "driver availability set to available, location tracking started");
      }
    } else {
      await _locationPublisher.stopTracking();
      if (kDebugMode) {
        print(
            "driver availability set to unavailable, location tracking stopped");
      }
    }
  }
}

class RideRequestProvider {
  static final StreamController<Map<String, dynamic>> _rideStreamController =
  StreamController.broadcast();

  static Stream<Map<String, dynamic>> get rideStream =>
      _rideStreamController.stream;

  static void addRide(Map<String, dynamic> data) {
    _rideStreamController.add(data);
  }
}
