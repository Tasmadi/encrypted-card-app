import '../models/bank_card.dart';
import '../services/card_repository.dart';

class CardPresenter {
  CardRepository cardRepository;

  CardPresenter({
    required this.cardRepository,
  });

  Future<List<BankCard>> getCards() async {
    return cardRepository.getCards();
  }

  Future<BankCard?> getCardById(int id) async {
    return cardRepository.getCardById(id);
  }

  Future<void> createCard(BankCard card) async {
    await cardRepository.createCard(card);
  }

  Future<void> addCard(BankCard card) async {
    await cardRepository.createCard(card);
  }

  Future<void> updateCard(BankCard card) async {
    await cardRepository.updateCard(card);
  }

  Future<void> deleteCard(int id) async {
    await cardRepository.deleteCard(id);
  }

  Future<List<BankCard>> searchCards(String query) async {
    return cardRepository.searchCards(query);
  }

  BankCard decryptCard(BankCard card) {
    return cardRepository.decryptCard(card);
  }
}
