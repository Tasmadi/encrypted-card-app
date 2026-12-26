import '../presenters/biometric_presenter.dart';
import '../presenters/card_presenter.dart';
import 'biometric_service.dart';
import 'card_repository.dart';
import 'encryption_service.dart';
import 'native_card_database_service.dart';
import '../presenters/nfc_presenter.dart';
import 'nfc_service.dart';
import '../presenters/banking_app_presenter.dart';
import 'banking_app_service.dart';

class ServiceLocator {
  static EncryptionService encryptionService = EncryptionService();

  static NativeCardDatabaseService nativeCardDatabaseService =
      NativeCardDatabaseService();

  static CardRepository cardRepository = CardRepository(
    encryptionService: encryptionService,
    databaseService: nativeCardDatabaseService,
  );

  static CardPresenter cardPresenter = CardPresenter(
    cardRepository: cardRepository,
  );

  static BiometricService biometricService = BiometricService();

  static BiometricPresenter biometricPresenter = BiometricPresenter(
    biometricService: biometricService,
  );

  static NfcService nfcService = NfcService();

  static NfcPresenter nfcPresenter = NfcPresenter(
    nfcService: nfcService,
  );

  static BankingAppService bankingAppService = BankingAppService();

  static BankingAppPresenter bankingAppPresenter = BankingAppPresenter(
    bankingAppService: bankingAppService,
  );
}
