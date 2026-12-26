import '../models/bank_card.dart';
import 'encryption_service.dart';
import 'native_card_database_service.dart';

class CardRepository {
  EncryptionService encryptionService;
  NativeCardDatabaseService databaseService;

  CardRepository({
    required this.encryptionService,
    required this.databaseService,
  });

  Future<List<BankCard>> getCards() async {
    List<BankCard> databaseCards = await databaseService.getCards();

    if (databaseCards.isEmpty) {
      String now = DateTime.now().toString();

      await createCard(
        BankCard(
          bankName: 'بانک نمونه',
          cardHolderName: 'کاربر نمونه',
          cardNumber: '0000000000000001',
          cvv2: '000',
          expireMonth: '12',
          expireYear: '08',
          note: 'کارت نمونه برای تست برنامه',
          createdAt: now,
          updatedAt: now,
        ),
      );

      databaseCards = await databaseService.getCards();
    }

    return databaseCards;
  }

  Future<BankCard?> getCardById(int id) async {
    List<BankCard> allCards = await getCards();

    for (BankCard card in allCards) {
      if (card.id == id) {
        return card;
      }
    }

    return null;
  }

  Future<void> createCard(BankCard card) async {
    BankCard encryptedCard = encryptCard(card);

    int id = await databaseService.insertCard(encryptedCard);
    encryptedCard.id = id;
  }

  Future<void> insertCard(BankCard card) async {
    await createCard(card);
  }

  Future<void> updateCard(BankCard card) async {
    BankCard encryptedCard = encryptCard(card);

    await databaseService.updateCard(encryptedCard);
  }

  Future<void> deleteCard(int id) async {
    await databaseService.deleteCard(id);
  }

  Future<List<BankCard>> searchCards(String query) async {
    List<BankCard> allCards = await getCards();
    List<BankCard> result = [];

    for (BankCard card in allCards) {
      BankCard decrypted = decryptCard(card);

      if (decrypted.bankName.contains(query) ||
          decrypted.cardHolderName.contains(query) ||
          decrypted.cardNumber.contains(query)) {
        result.add(card);
      }
    }

    return result;
  }

  BankCard encryptCard(BankCard card) {
    return card.copyWith(
      cardNumber: encryptionService.encryptText(card.cardNumber),
      cvv2: encryptionService.encryptText(card.cvv2),
      expireMonth: encryptionService.encryptText(card.expireMonth),
      expireYear: encryptionService.encryptText(card.expireYear),
      note: encryptionService.encryptText(card.note),
    );
  }

  BankCard decryptCard(BankCard card) {
    return card.copyWith(
      cardNumber: encryptionService.decryptText(card.cardNumber),
      cvv2: encryptionService.decryptText(card.cvv2),
      expireMonth: encryptionService.decryptText(card.expireMonth),
      expireYear: encryptionService.decryptText(card.expireYear),
      note: encryptionService.decryptText(card.note),
    );
  }
}
