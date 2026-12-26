import 'package:flutter/material.dart';

import 'utils/app_routes.dart';
import 'utils/app_strings.dart';
import 'views/add_card_screen.dart';
import 'views/banking_apps_screen.dart';
import 'views/biometric_lock_screen.dart';
import 'views/card_detail_screen.dart';
import 'views/card_list_screen.dart';
import 'views/nfc_screen.dart';
import 'views/search_screen.dart';
import 'views/settings_screen.dart';
import 'views/splash_screen.dart';
import 'services/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ServiceLocator.encryptionService.loadKey();

  runApp(EncryptedCardApp());
}

class EncryptedCardApp extends StatelessWidget {
  EncryptedCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Ray',
        scaffoldBackgroundColor: Color(0xfff5f7fb),
        primaryColor: Color(0xff1d4ed8),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xff1d4ed8),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => SplashScreen(),
        AppRoutes.biometric: (context) => BiometricLockScreen(),
        AppRoutes.cardList: (context) => CardListScreen(),
        AppRoutes.addCard: (context) => AddCardScreen(),
        AppRoutes.cardDetail: (context) => CardDetailScreen(),
        AppRoutes.search: (context) => SearchScreen(),
        AppRoutes.nfc: (context) => NfcScreen(),
        AppRoutes.bankingApps: (context) => BankingAppsScreen(),
        AppRoutes.settings: (context) => SettingsScreen(),
      },
    );
  }
}
