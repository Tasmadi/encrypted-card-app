import 'package:flutter/services.dart';

import '../models/bank_card.dart';

class NativeCardDatabaseService {
  MethodChannel channel = MethodChannel('card_app/database');

  Future<List<BankCard>> getCards() async {
    try {
      Object? result = await channel.invokeMethod('getCards');

      if (result is List) {
        List<BankCard> cards = [];

        for (Object? item in result) {
          if (item is Map) {
            cards.add(
              BankCard.fromMap(
                Map<String, dynamic>.from(item),
              ),
            );
          }
        }

        return cards;
      }

      return [];
    } catch (error) {
      return [];
    }
  }

  Future<int> insertCard(BankCard card) async {
    try {
      Object? result = await channel.invokeMethod(
        'insertCard',
        card.toMap(),
      );

      if (result is num) {
        return result.toInt();
      }

      return 0;
    } catch (error) {
      return 0;
    }
  }

  Future<bool> updateCard(BankCard card) async {
    try {
      Object? result = await channel.invokeMethod(
        'updateCard',
        card.toMap(),
      );

      return result == true;
    } catch (error) {
      return false;
    }
  }

  Future<bool> deleteCard(int id) async {
    try {
      Object? result = await channel.invokeMethod(
        'deleteCard',
        {
          'id': id,
        },
      );

      return result == true;
    } catch (error) {
      return false;
    }
  }
}
