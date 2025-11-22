// location_publisher.dart
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart'; // For kDebugMode
import 'package:geolocator/geolocator.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

class LocationPublisher {
  static final LocationPublisher _instance = LocationPublisher._internal();
  factory LocationPublisher() => _instance;

  LocationPublisher._internal();

  MqttServerClient? _client;
  bool _isTracking = false;
  StreamSubscription<Position>? _positionStreamSubscription;

  Future<void> startTracking(String driverId, String brokerAddress,
      String clientId, String username, String password) async {
    if (_isTracking) return;

    _client = MqttServerClient(brokerAddress, clientId);
    //_client!.logging = kDebugMode; // Enable logging in debug mode
    _client!.onConnected = onConnected;
    _client!.onDisconnected = onDisconnected;
    _client!.onSubscribed = onSubscribed;
    _client!.onSubscribeFail = onSubscribeFail;
    _client!.pongCallback = pong;

    final connMess = MqttConnectMessage()
        .withWillTopic('willtopic')
        .withWillMessage('My Client is gone away')
        .authenticateAs(username, password)
        .startClean()
        .withWillQos(MqttQos.atLeastOnce);

    _client!.connectionMessage = connMess;

    try {
      await _client!.connect();
    } catch (e) {
      if (kDebugMode) {
        print('Exception: $e');
      }
      _client!.disconnect();
      return;
    }

    _isTracking = true;
    _startLocationUpdates(driverId);
  }

  Future<void> stopTracking() async {
    if (!_isTracking) return;

    _isTracking = false;
    _positionStreamSubscription?.cancel();
    _client?.disconnect();
    _client = null;
  }

  Future<void> _startLocationUpdates(String driverId) async {
    final locationSettings = const LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // Adjust as needed
    );

    _positionStreamSubscription =
        Geolocator.getPositionStream(locationSettings: locationSettings)
            .listen((Position position) {
      if (_isTracking) {
        _publishLocation(driverId, position);
      }
    });
  }

  void _publishLocation(String driverId, Position position) {
    final locationData = {
      'driverId': driverId,
      'latitude': position.latitude,
      'longitude': position.longitude,
      'timestamp': position.timestamp.toIso8601String(),
    };

    final payload = jsonEncode(locationData);
    final builder = MqttClientPayloadBuilder();
    builder.addString(payload);

    _client?.publishMessage(
        'driver/location/$driverId', MqttQos.atLeastOnce, builder.payload!);
  }

  // MQTT Callback functions
  void onConnected() {
    if (kDebugMode) {
      print('MQTT client connected');
    }
  }

  void onDisconnected() {
    if (kDebugMode) {
      print('MQTT client disconnected');
    }
  }

  void onSubscribed(String topic) {
    if (kDebugMode) {
      print('Subscribed topic: $topic');
    }
  }

  void onSubscribeFail(String topic) {
    if (kDebugMode) {
      print('Failed to subscribe $topic');
    }
  }

  void pong() {
    if (kDebugMode) {
      print('Ping response client callback invoked');
    }
  }
}
