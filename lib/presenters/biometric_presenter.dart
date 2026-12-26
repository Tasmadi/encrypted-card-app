import '../services/biometric_service.dart';

class BiometricPresenter {
  BiometricService biometricService;

  BiometricPresenter({
    required this.biometricService,
  });

  Future<bool> authenticate() async {
    return biometricService.authenticate();
  }

  Future<bool> canAuthenticate() async {
    return biometricService.canAuthenticate();
  }
}
