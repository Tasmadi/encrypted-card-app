class BankCard {
  int? id;
  String bankName;
  String cardHolderName;
  String cardNumber;
  String cvv2;
  String expireMonth;
  String expireYear;
  String note;
  String createdAt;
  String updatedAt;

  BankCard({
    this.id,
    required this.bankName,
    required this.cardHolderName,
    required this.cardNumber,
    required this.cvv2,
    required this.expireMonth,
    required this.expireYear,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  String get maskedCardNumber {
    if (cardNumber.length < 4) {
      return cardNumber;
    }

    String lastFour = cardNumber.substring(cardNumber.length - 4);

    return '**** **** **** $lastFour';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bankName': bankName,
      'cardHolderName': cardHolderName,
      'cardNumber': cardNumber,
      'cvv2': cvv2,
      'expireMonth': expireMonth,
      'expireYear': expireYear,
      'note': note,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  factory BankCard.fromMap(Map<String, dynamic> map) {
    return BankCard(
      id: map['id'] == null ? null : (map['id'] as num).toInt(),
      bankName: map['bankName'] ?? '',
      cardHolderName: map['cardHolderName'] ?? '',
      cardNumber: map['cardNumber'] ?? '',
      cvv2: map['cvv2'] ?? '',
      expireMonth: map['expireMonth'] ?? '',
      expireYear: map['expireYear'] ?? '',
      note: map['note'] ?? '',
      createdAt: map['createdAt'] ?? '',
      updatedAt: map['updatedAt'] ?? map['createdAt'] ?? '',
    );
  }

  BankCard copyWith({
    int? id,
    String? bankName,
    String? cardHolderName,
    String? cardNumber,
    String? cvv2,
    String? expireMonth,
    String? expireYear,
    String? note,
    String? createdAt,
    String? updatedAt,
  }) {
    return BankCard(
      id: id ?? this.id,
      bankName: bankName ?? this.bankName,
      cardHolderName: cardHolderName ?? this.cardHolderName,
      cardNumber: cardNumber ?? this.cardNumber,
      cvv2: cvv2 ?? this.cvv2,
      expireMonth: expireMonth ?? this.expireMonth,
      expireYear: expireYear ?? this.expireYear,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
