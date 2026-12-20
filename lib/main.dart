import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'controller_page.dart';
import 'core/api_client.dart';
import 'core/app_config.dart';
import 'services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock landscape dari awal sebelum apapun tampil
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  ApiClient.instance.setBaseUrl(AppConfig.apiBaseUrl);
  debugPrint('[MAIN] API Base URL: ${AppConfig.apiBaseUrl}');

  try {
    final authService = AuthService();
    final restored = await authService.restoreSession();
    if (!restored) {
      debugPrint('[MAIN] Mencoba auto-login...');
      await authService.login('rama@spedi.io', 'pctspedi');
    }
    debugPrint('[MAIN] Auth siap');
  } catch (e) {
    debugPrint('[MAIN] Auth gagal: $e');
  }

  runApp(const ShipControllerApp());
}

class ShipControllerApp extends StatelessWidget {
  const ShipControllerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SPEDI RC Controller',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF06B6D4),
        scaffoldBackgroundColor: const Color(0xFF020617),
      ),
      // ✅ LANGSUNG KE CONTROLLER - AUTO-LOGIN DI BACKGROUND!
      home: const ShipControllerPage(username: 'Guest'),
    );
  }
}
