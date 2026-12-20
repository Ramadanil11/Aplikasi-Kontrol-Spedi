import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

import '../../core/app_config.dart';

/// Android/iOS/Windows: TCP langsung ke broker (port 1883).
MqttClient createPlatformMqttClient(String clientId) {
  return MqttServerClient.withPort(
    AppConfig.mqttHost,
    clientId,
    AppConfig.mqttPort,
  );
}
