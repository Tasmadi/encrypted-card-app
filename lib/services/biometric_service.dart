import 'package:local_auth/local_auth.dart';

class BiometricService {
  LocalAuthentication localAuth = LocalAuthentication();

  Future<bool> canAuthenticate() async {
    try {
      bool canCheckBiometrics = await localAuth.canCheckBiometrics;
      bool isDeviceSupported = await localAuth.isDeviceSupported();

      if (canCheckBiometrics || isDeviceSupported) {
        return true;
      }

      return false;
    } catch (error) {
      return false;
    }
  }

  Future<bool> authenticate() async {
    try {
      bool available = await canAuthenticate();

      if (!available) {
        return false;
      }

      bool result = await localAuth.authenticate(
        localizedReason: 'برای ورود به برنامه کارت امن احراز هویت انجام دهید.',
        options: AuthenticationOptions(
          biometricOnly: false,
          stickyAuth: true,
        ),
      );

      return result;
    } catch (error) {
      return false;
    }
  }
}
