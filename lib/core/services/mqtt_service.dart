import 'dart:async';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

class MqttService {
  late MqttServerClient client;
  bool _isConnecting = false;

  // 🔹 Connect to MQTT broker
  Future<void> connect() async {
    if (_isConnecting) return;
    _isConnecting = true;

    client = MqttServerClient(
      'broker.hivemq.com', // 🟢 MQTT broker
      'driver_${DateTime.now().millisecondsSinceEpoch}', // unique client ID
    );

    client.port = 1883; // default port
    client.keepAlivePeriod = 30;
    client.logging(on: false);
    client.secure = false;
    client.onDisconnected = onDisconnected;
    client.onConnected = onConnected;
    client.onSubscribed = onSubscribed;

    // Optional: clean session, QOS setup
    final connMessage = MqttConnectMessage()
        .withClientIdentifier('flutter_driver_${DateTime.now().millisecondsSinceEpoch}')
        .startClean()
        .keepAliveFor(30)
        .withWillQos(MqttQos.atLeastOnce);
    client.connectionMessage = connMessage;

    try {
      print('🔌 Connecting to MQTT broker...');
      await client.connect();
      if (client.connectionStatus?.state == MqttConnectionState.connected) {
        print('✅ MQTT connected to ${client.server}');
      } else {
        print('⚠️ MQTT connection failed: ${client.connectionStatus}');
        client.disconnect();
      }
    } catch (e) {
      print('❌ MQTT connection exception: $e');
      client.disconnect();
    } finally {
      _isConnecting = false;
    }
  }

  // 🔹 Send location payload to topic
  void sendLocation(double lat, double lng, String driverId) {
    if (client.connectionStatus?.state == MqttConnectionState.connected) {
      final payload = '{"driverId": "$driverId", "lat": $lat, "lng": $lng}';
      final builder = MqttClientPayloadBuilder()..addString(payload);
      client.publishMessage(
        'drivers/locations', // topic name
        MqttQos.atLeastOnce,
        builder.payload!,
        retain: false,
      );
      print('📡 Sent: $payload');
    } else {
      print('⚠️ Cannot send, MQTT not connected');
    }
  }

  // 🔹 Handle disconnection
  void onDisconnected() {
    print('🔴 MQTT disconnected');
    // Auto-reconnect after 5s
    Future.delayed(const Duration(seconds: 5), () {
      if (client.connectionStatus?.state != MqttConnectionState.connected) {
        print('♻️ Reconnecting MQTT...');
        connect();
      }
    });
  }

  // 🔹 Handle successful connection
  void onConnected() {
    print('🟢 MQTT connected successfully!');
    // Optionally subscribe to driver-specific topic
    client.subscribe('drivers/ack', MqttQos.atLeastOnce);
  }

  // 🔹 Handle successful subscription
  void onSubscribed(String topic) {
    print('✅ Subscribed to topic: $topic');
  }

  // 🔹 Disconnect cleanly
  void disconnect() {
    client.disconnect();
    print('🔌 MQTT disconnected manually');
  }
}
