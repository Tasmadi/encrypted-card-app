import 'package:flutter/services.dart';

class NfcService {
  MethodChannel channel = MethodChannel('card_app/nfc');

  Future<Map<String, dynamic>> checkNfcStatus() async {
    try {
      Object? result = await channel.invokeMethod('checkNfcStatus');

      if (result is Map) {
        return Map<String, dynamic>.from(result);
      }

      return getDefaultStatus();
    } catch (error) {
      return getDefaultStatus();
    }
  }

  Future<Map<String, dynamic>> startNfcScan() async {
    try {
      Object? result = await channel.invokeMethod('startNfcScan');

      if (result is Map) {
        return Map<String, dynamic>.from(result);
      }

      return getDefaultStatus();
    } catch (error) {
      return getDefaultStatus();
    }
  }

  Map<String, dynamic> getDefaultStatus() {
    return {
      'available': false,
      'enabled': false,
      'message': 'NFC در این دستگاه در دسترس نیست.',
      'tagId': '',
      'technologies': '',
    };
  }
}
