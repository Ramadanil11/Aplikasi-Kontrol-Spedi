import 'package:mqtt_client/mqtt_browser_client.dart';
import 'package:mqtt_client/mqtt_client.dart';

import '../../core/app_config.dart';

/// Flutter Web: WebSocket ke broker (port 9001). MqttServerClient memakai
/// dart:io SecurityContext sehingga tidak bisa jalan di browser.
MqttClient createPlatformMqttClient(String clientId) {
  final client = MqttBrowserClient.withPort(
    AppConfig.mqttWsUrl,
    clientId,
    AppConfig.mqttWsPort,
  );
  client.websocketProtocols = MqttClientConstants.protocolsSingleDefault;
  return client;
}
