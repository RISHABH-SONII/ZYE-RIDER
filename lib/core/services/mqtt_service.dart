// import 'dart:async';
// import 'package:mqtt_client/mqtt_client.dart';
// import 'package:mqtt_client/mqtt_server_client.dart';
//
// class MqttService {
//   MqttServerClient? _client;
//   bool _isConnecting = false;
//
//   bool get _isConnected =>
//       _client?.connectionStatus?.state == MqttConnectionState.connected;
//
//   // 🔹 Connect to MQTT broker
//   Future<bool> connect() async {
//     if (_isConnected) {
//       return true;
//     }
//     if (_isConnecting) {
//       return false;
//     }
//     _isConnecting = true;
//
//     _client = MqttServerClient(
//       'broker.hivemq.com', // 🟢 MQTT broker
//       'driver_${DateTime.now().millisecondsSinceEpoch}', // unique client ID
//     );
//
//     _client!.port = 1883; // default port
//     _client!.keepAlivePeriod = 30;
//     _client!.logging(on: false);
//     _client!.secure = false;
//     _client!.onDisconnected = onDisconnected;
//     _client!.onConnected = onConnected;
//     _client!.onSubscribed = onSubscribed;
//
//     // Optional: clean session, QOS setup
//     final connMessage = MqttConnectMessage()
//         .withClientIdentifier(
//             'flutter_driver_${DateTime.now().millisecondsSinceEpoch}')
//         .authenticateAs("", "")
//         .startClean()
//         .keepAliveFor(30)
//         .withWillQos(MqttQos.atLeastOnce);
//     _client!.connectionMessage = connMessage;
//
//     try {
//       print('🔌 Connecting to MQTT broker...');
//       await _client!.connect();
//       if (_isConnected) {
//         print('✅ MQTT connected to ${_client!.server}');
//         return true;
//       }
//       print('⚠️ MQTT connection failed: ${_client!.connectionStatus}');
//       _client!.disconnect();
//       return false;
//     } catch (e) {
//       print('❌ MQTT connection exception: $e');
//       _client?.disconnect();
//       return false;
//     } finally {
//       _isConnecting = false;
//     }
//   }
//
//   // 🔹 Send location payload to topic
//   void sendLocation(double lat, double lng, String driverId) {
//     if (!_isConnected) {
//       print('⚠️ Cannot send, MQTT not connected');
//       return;
//     }
//     final payload = '{"driverId": "$driverId", "lat": $lat, "lng": $lng}';
//     final builder = MqttClientPayloadBuilder()..addString(payload);
//     _client!.publishMessage(
//       'drivers/locations', // topic name
//       MqttQos.atLeastOnce,
//       builder.payload!,
//       retain: false,
//     );
//     print('📡 Sent: $payload');
//   }
//
//   // 🔹 Handle disconnection
//   void onDisconnected() {
//     print('🔴 MQTT disconnected');
//     // Auto-reconnect after 5s
//     Future.delayed(const Duration(seconds: 5), () async {
//       if (!_isConnected) {
//         print('♻️ Reconnecting MQTT...');
//         await connect();
//       }
//     });
//   }
//
//   // 🔹 Handle successful connection
//   void onConnected() {
//     print('🟢 MQTT connected successfully!');
//     // Optionally subscribe to driver-specific topic
//     _client?.subscribe('drivers/ack', MqttQos.atLeastOnce);
//   }
//
//   // 🔹 Handle successful subscription
//   void onSubscribed(String topic) {
//     print('✅ Subscribed to topic: $topic');
//   }
//
//   // 🔹 Disconnect cleanly
//   void disconnect() {
//     if (_client == null) {
//       return;
//     }
//     _client!.disconnect();
//     print('🔌 MQTT disconnected manually');
//   }
// }

import 'dart:async';
import 'dart:convert';

import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

class MqttService {
  static const String _brokerHost = '139.5.190.213';
  static const int _brokerPort = 1883;
  static const String _baseClientId = 'driver-app-client';
  static const String _topicPrefix = 'zye/location/driver';

  MqttServerClient? _client;
  bool _isConnecting = false;
  String? _lastDriverKey;
  String? _currentClientId;
  String? _currentAckTopic;

  bool get _isConnected =>
      _client?.connectionStatus?.state == MqttConnectionState.connected;

  String? get currentClientId => _currentClientId ?? _client?.clientIdentifier;

  String topicForDriver(String driverId) => '$_topicPrefix/$driverId';

  // 🔹 Connect to MQTT broker with driver-specific clientId
  Future<bool> connect(String driverKey) async {
    if (driverKey.isEmpty) {
      print('⚠️ Driver key missing, cannot connect.');
      return false;
    }

    _lastDriverKey = driverKey;

    if (_isConnected) return true;
    if (_isConnecting) return false;

    _isConnecting = true;

    final clientId = '$_baseClientId-$driverKey';
    _currentClientId = clientId;
    _currentAckTopic = '${topicForDriver(driverKey)}';
    _client = MqttServerClient.withPort(
      _brokerHost,
      clientId,
      _brokerPort,
    );

    _client!.keepAlivePeriod = 60;
    _client!.logging(on: true);
    _client!.secure = false;

    _client!.onDisconnected = onDisconnected;
    _client!.onConnected = onConnected;
    _client!.onSubscribed = onSubscribed;
    _client!.pongCallback = pong;

    final connMessage = MqttConnectMessage()
        .withClientIdentifier(clientId)
        .startClean()
        .keepAliveFor(60)
        .withWillTopic('$_topicPrefix/$driverKey/status')
        .withWillMessage('offline')
        .withWillQos(MqttQos.atLeastOnce);

    _client!.connectionMessage = connMessage;

    try {
      print('🔌 Connecting to MQTT broker as $clientId ...');
      await _client!.connect();
      if (_isConnected) {
        print('✅ MQTT connected to ${_client!.server}');
        return true;
      }
      print('⚠️ MQTT connection failed: ${_client!.connectionStatus}');
      _client!.disconnect();
      return false;
    } catch (e) {
      print('❌ MQTT connection exception: $e');
      _client?.disconnect();
      return false;
    } finally {
      _isConnecting = false;
    }
  }

  // 🔹 Send location payload to topic (returns info string)
  String? sendLocation(
    double lat,
    double lng,
    String driverId, {
    required String vehicleId,
    DateTime? timestamp, String? rideId,

  }) {
    if (!_isConnected) {
      print('⚠️ Cannot send, MQTT not connected');
      return null;
    }
    final topic = topicForDriver(driverId);
    final ts = ((timestamp ?? DateTime.now())
            .millisecondsSinceEpoch ~/ 1000)
        .toString();
    dynamic payload;
    if(rideId != null){
      payload = jsonEncode({
        "driverId": driverId,
        "vehicleId": vehicleId,
        "latitude": lat,
        "longitude": lng,
        "timestamp": ts,
        "rideId":rideId
      });
    }
    else{
      payload = jsonEncode({
        "driverId": driverId,
        "vehicleId": vehicleId,
        "latitude": lat,
        "longitude": lng,
        "timestamp": ts,
      });
    }

    final builder = MqttClientPayloadBuilder()..addString(payload);
    _client!.publishMessage(
      topic,
      MqttQos.atLeastOnce,
      builder.payload!,
      retain: false,
    );
    final clientId = currentClientId ?? 'unknown-client';
    final logMessage =
        '📡 Sent to $topic via $clientId :: $payload';
    print(logMessage);
    return 'Topic: $topic\nClient: $clientId\nVehicle: $vehicleId\nLat: ${lat.toStringAsFixed(6)}, Lng: ${lng.toStringAsFixed(6)}\nTimestamp: $ts';
  }

  // 🔹 Handle incoming messages
  void listenMessages() {
    _client?.updates?.listen((List<MqttReceivedMessage<MqttMessage?>>? c) {
      final recMessage = c![0].payload as MqttPublishMessage;
      final payload =
      MqttPublishPayload.bytesToStringAsString(recMessage.payload.message);
      print('📨 Received message: $payload from topic: ${c[0].topic}');
    });
  }

  // 🔹 Handle disconnection
  void onDisconnected() {
    print('🔴 MQTT disconnected');
    // Auto-reconnect after 5s
    Future.delayed(const Duration(seconds: 5), () async {
      if (!_isConnected && _lastDriverKey != null) {
        print('♻️ Reconnecting MQTT...');
        await connect(_lastDriverKey!);
      }
    });
  }

  // 🔹 Handle successful connection
  void onConnected() {
    print('🟢 MQTT connected successfully!');
    if (_currentAckTopic != null) {
      _client?.subscribe(_currentAckTopic!, MqttQos.atLeastOnce);
    }
    listenMessages();
  }

  // 🔹 Handle successful subscription
  void onSubscribed(String topic) {
    print('✅ Subscribed to topic: $topic');
  }

  // 🔹 Ping callback
  void pong() {
    print('🏓 Ping response received');
  }

  // 🔹 Disconnect cleanly
  void disconnect() {
    if (_client == null) return;
    _client!.disconnect();
    _currentClientId = null;
    print('🔌 MQTT disconnected manually');
  }
}
