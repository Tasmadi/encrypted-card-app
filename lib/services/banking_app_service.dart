import 'package:flutter/services.dart';

class BankingAppService {
  MethodChannel channel = MethodChannel('card_app/banking_apps');

  Future<List<Map<String, dynamic>>> getInstalledBankingApps() async {
    try {
      Object? result = await channel.invokeMethod('getInstalledBankingApps');

      if (result is List) {
        List<Map<String, dynamic>> apps = [];

        for (Object? item in result) {
          if (item is Map) {
            apps.add(
              Map<String, dynamic>.from(item),
            );
          }
        }

        return apps;
      }

      return [];
    } catch (error) {
      return [];
    }
  }

  Future<bool> openBankingApp(String packageName) async {
    try {
      Object? result = await channel.invokeMethod(
        'openBankingApp',
        {
          'packageName': packageName,
        },
      );

      return result == true;
    } catch (error) {
      return false;
    }
  }
}
