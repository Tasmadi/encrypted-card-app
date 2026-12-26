import '../services/nfc_service.dart';

class NfcPresenter {
  NfcService nfcService;

  NfcPresenter({
    required this.nfcService,
  });

  Future<Map<String, dynamic>> checkNfcStatus() async {
    return nfcService.checkNfcStatus();
  }

  Future<Map<String, dynamic>> startNfcScan() async {
    return nfcService.startNfcScan();
  }
}
