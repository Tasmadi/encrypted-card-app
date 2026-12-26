import 'package:encrypt/encrypt.dart';
import 'package:flutter/services.dart';

class EncryptionService {
  MethodChannel channel = MethodChannel('card_app/secure_key');

  String secretKey = '';
  String ivKey = 'CARD-DEMO-IV-001';

  Future<void> loadKey() async {
    try {
      Object? result = await channel.invokeMethod('getEncryptionKey');

      if (result is String && result.length == 32) {
        secretKey = result;
      }
    } catch (error) {
      secretKey = '';
    }
  }

  String getSecretKey() {
    if (secretKey.length == 32) {
      return secretKey;
    }

    return '00000000000000000000000000000000';
  }

  Encrypter getEncrypter() {
    Key key = Key.fromUtf8(getSecretKey());
    return Encrypter(AES(key));
  }

  IV getIv() {
    return IV.fromUtf8(ivKey);
  }

  String encryptText(String value) {
    if (value.isEmpty) {
      return '';
    }

    Encrypter encrypter = getEncrypter();
    IV iv = getIv();

    Encrypted encrypted = encrypter.encrypt(value, iv: iv);

    return encrypted.base64;
  }

  String decryptText(String value) {
    if (value.isEmpty) {
      return '';
    }

    try {
      Encrypter encrypter = getEncrypter();
      IV iv = getIv();

      return encrypter.decrypt64(value, iv: iv);
    } catch (error) {
      return value;
    }
  }
}
