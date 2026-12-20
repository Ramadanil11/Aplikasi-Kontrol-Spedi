/// Endpoint backend self-hosted (ganti ke HTTPS saat TLS tersedia).
abstract final class AppConfig {
  static const String apiBaseUrl = 'http://43.134.123.15:3000';

  static const String mqttHost = '43.134.123.15';
  static const int mqttPort = 1883;
  static const String mqttWsUrl = 'ws://43.134.123.15:9001';
  static const int mqttWsPort = 9001;
  static const String mqttUsername = 'device';
  static const String mqttPassword = 'spedi2026';

  /// Path relatif untuk Server-Sent Events (jika dipakai nanti).
  static const String eventsPath = '/events';

  static const String wsControlPath = '/control';
}