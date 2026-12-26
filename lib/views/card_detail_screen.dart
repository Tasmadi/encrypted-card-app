import 'package:flutter/material.dart';

import '../models/bank_card.dart';
import '../services/service_locator.dart';
import '../utils/app_colors.dart';

class CardDetailScreen extends StatefulWidget {
  CardDetailScreen({super.key});

  @override
  State<CardDetailScreen> createState() {
    return _CardDetailScreenState();
  }
}

class _CardDetailScreenState extends State<CardDetailScreen> {
  bool deleting = false;

  Future<void> deleteCard(BankCard card) async {
    if (card.id == null) {
      return;
    }

    bool? result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('حذف کارت'),
            content: Text('آیا از حذف این کارت مطمئن هستید؟'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context, false);
                },
                child: Text('خیر'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: Text(
                  'حذف',
                  style: TextStyle(
                    color: AppColors.danger,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    if (result != true) {
      return;
    }

    setState(() {
      deleting = true;
    });

    await ServiceLocator.cardPresenter.deleteCard(card.id!);

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> editCard(BankCard card) async {
    Object? result = await Navigator.pushNamed(
      context,
      '/add-card',
      arguments: card,
    );

    if (result == true && mounted) {
      Navigator.pop(context, true);
    }
  }

  Widget buildCreditCard(BankCard card) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.account_balance,
                color: AppColors.gold,
                size: 26,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  card.bankName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Icon(
                Icons.lock,
                color: Colors.white70,
                size: 22,
              ),
            ],
          ),
          SizedBox(height: 28),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(
              card.cardNumber,
              style: TextStyle(
                color: Colors.white,
                fontSize: 23,
                letterSpacing: 1.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: Text(
                  card.cardHolderName,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ),
              Text(
                '${card.expireMonth}/${card.expireYear}',
                style: TextStyle(
                  color: AppColors.gold,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildInfoTile({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 12,
                  ),
                ),
                SizedBox(height: 5),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    value.isEmpty ? '-' : value,
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildActions(BankCard card) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: deleting
                ? null
                : () {
                    editCard(card);
                  },
            icon: Icon(Icons.edit),
            label: Text('ویرایش'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: deleting
                ? null
                : () {
                    deleteCard(card);
                  },
            icon: deleting
                ? SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Icon(Icons.delete),
            label: Text('حذف'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
              foregroundColor: Colors.white,
              minimumSize: Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildNoCard() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text('جزئیات کارت'),
        ),
        body: Center(
          child: Text(
            'کارت انتخاب‌شده معتبر نیست.',
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Object? args = ModalRoute.of(context)?.settings.arguments;

    if (args is! BankCard) {
      return buildNoCard();
    }

    BankCard card = args;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text('جزئیات کارت'),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(18),
          child: Column(
            children: [
              buildCreditCard(card),
              SizedBox(height: 18),
              buildInfoTile(
                title: 'شماره کارت کامل',
                value: card.cardNumber,
                icon: Icons.credit_card,
              ),
              buildInfoTile(
                title: 'CVV2',
                value: card.cvv2,
                icon: Icons.password,
              ),
              buildInfoTile(
                title: 'تاریخ انقضا',
                value: '${card.expireMonth}/${card.expireYear}',
                icon: Icons.date_range,
              ),
              buildInfoTile(
                title: 'یادداشت',
                value: card.note,
                icon: Icons.note,
              ),
              buildInfoTile(
                title: 'زمان ثبت',
                value: card.createdAt,
                icon: Icons.access_time,
              ),
              SizedBox(height: 10),
              buildActions(card),
            ],
          ),
        ),
      ),
    );
  }
}
