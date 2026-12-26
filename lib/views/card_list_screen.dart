import 'package:flutter/material.dart';

import '../models/bank_card.dart';
import '../services/service_locator.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_strings.dart';
import '../widgets/bank_card_widget.dart';

class CardListScreen extends StatefulWidget {
  CardListScreen({super.key});

  @override
  State<CardListScreen> createState() {
    return _CardListScreenState();
  }
}

class _CardListScreenState extends State<CardListScreen> {
  List<BankCard> cards = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadCards();
  }

  Future<void> loadCards() async {
    List<BankCard> encryptedCards =
        await ServiceLocator.cardPresenter.getCards();

    List<BankCard> decryptedCards = [];

    for (BankCard card in encryptedCards) {
      decryptedCards.add(
        ServiceLocator.cardPresenter.decryptCard(card),
      );
    }

    if (mounted) {
      setState(() {
        cards = decryptedCards;
        loading = false;
      });
    }
  }

  Future<void> openCardDetail(BankCard card) async {
    Object? result = await Navigator.pushNamed(
      context,
      AppRoutes.cardDetail,
      arguments: card,
    );

    if (result == true) {
      loadCards();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text(AppStrings.cardListTitle),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.search);
              },
              icon: Icon(Icons.search),
            ),
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.settings);
              },
              icon: Icon(Icons.settings),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          onPressed: () async {
            await Navigator.pushNamed(context, AppRoutes.addCard);
            loadCards();
          },
          child: Icon(Icons.add),
        ),
        body: loading
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    SizedBox(height: 20),
                    Text(
                      'عملیات',
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    _buildActionTile(
                      title: 'افزودن کارت جدید',
                      description: 'ذخیره امن اطلاعات کارت بانکی',
                      icon: Icons.add_card,
                      route: AppRoutes.addCard,
                    ),
                    _buildActionTile(
                      title: 'جستجوی کارت‌ها',
                      description: 'جستجو بر اساس نام بانک یا شماره کارت',
                      icon: Icons.search,
                      route: AppRoutes.search,
                    ),
                    _buildActionTile(
                      title: 'خواندن کارت با NFC',
                      description:
                          'بررسی و خواندن اطلاعات NFC در صورت پشتیبانی',
                      icon: Icons.nfc,
                      route: AppRoutes.nfc,
                    ),
                    _buildActionTile(
                      title: 'اپلیکیشن‌های بانکی نصب‌شده',
                      description: 'بررسی برنامه‌های بانکی موجود روی دستگاه',
                      icon: Icons.apps,
                      route: AppRoutes.bankingApps,
                    ),
                    SizedBox(height: 20),
                    Text(
                      'کارت‌های ذخیره‌شده',
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    _buildCardsList(),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.credit_card,
            color: Colors.white,
            size: 40,
          ),
          SizedBox(height: 16),
          Text(
            'مدیریت امن کارت‌ها',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'اطلاعات حساس کارت‌ها قبل از ذخیره رمزنگاری می‌شوند و فقط هنگام نمایش رمزگشایی خواهند شد.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile({
    required String title,
    required String description,
    required IconData icon,
    required String route,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () async {
          await Navigator.pushNamed(context, route);
          loadCards();
        },
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  icon,
                  color: AppColors.primary,
                  size: 27,
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      description,
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: AppColors.textGrey,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardsList() {
    if (cards.isEmpty) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(
              Icons.credit_card_off,
              color: AppColors.textGrey,
              size: 55,
            ),
            SizedBox(height: 12),
            Text(
              'هنوز کارتی ذخیره نشده است.',
              style: TextStyle(
                color: AppColors.textGrey,
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: cards.map((card) {
        return BankCardWidget(
          card: card,
          onTap: () {
            openCardDetail(card);
          },
        );
      }).toList(),
    );
  }
}
