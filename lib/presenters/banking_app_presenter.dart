import '../services/banking_app_service.dart';

class BankingAppPresenter {
  BankingAppService bankingAppService;

  BankingAppPresenter({
    required this.bankingAppService,
  });

  Future<List<Map<String, dynamic>>> getInstalledBankingApps() async {
    return bankingAppService.getInstalledBankingApps();
  }

  Future<bool> openBankingApp(String packageName) async {
    return bankingAppService.openBankingApp(packageName);
  }
}
