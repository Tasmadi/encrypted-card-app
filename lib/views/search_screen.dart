import 'package:flutter/material.dart';

import '../models/bank_card.dart';
import '../services/service_locator.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../widgets/bank_card_widget.dart';

class SearchScreen extends StatefulWidget {
  SearchScreen({super.key});

  @override
  State<SearchScreen> createState() {
    return _SearchScreenState();
  }
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();

  List<BankCard> results = [];
  bool loading = true;
  String currentQuery = '';

  @override
  void initState() {
    super.initState();
    searchCards('');
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> searchCards(String query) async {
    currentQuery = query;

    setState(() {
      loading = true;
    });

    List<BankCard> encryptedCards =
        await ServiceLocator.cardPresenter.searchCards(query.trim());

    List<BankCard> decryptedCards = [];

    for (BankCard card in encryptedCards) {
      decryptedCards.add(
        ServiceLocator.cardPresenter.decryptCard(card),
      );
    }

    if (mounted) {
      setState(() {
        results = decryptedCards;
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
      searchCards(currentQuery);
    }
  }

  Widget buildSearchBox() {
    return TextField(
      controller: searchController,
      onChanged: (value) {
        searchCards(value);
      },
      decoration: InputDecoration(
        hintText: 'نام بانک، صاحب کارت یا شماره کارت',
        prefixIcon: Icon(
          Icons.search,
          color: AppColors.primary,
        ),
        suffixIcon: searchController.text.isEmpty
            ? null
            : IconButton(
                onPressed: () {
                  searchController.clear();
                  searchCards('');
                },
                icon: Icon(Icons.close),
              ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(
            color: AppColors.primary,
            width: 1.4,
          ),
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 18),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lock_open,
            color: AppColors.primary,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'جستجو روی اطلاعات رمزگشایی‌شده انجام می‌شود، ولی اطلاعات حساس هنگام ذخیره رمزنگاری شده‌اند.',
              style: TextStyle(
                color: AppColors.primaryDark,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildResults() {
    if (loading) {
      return Padding(
        padding: EdgeInsets.only(top: 50),
        child: Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        ),
      );
    }

    if (results.isEmpty) {
      return Padding(
        padding: EdgeInsets.only(top: 55),
        child: Column(
          children: [
            Icon(
              Icons.search_off,
              size: 80,
              color: AppColors.textGrey,
            ),
            SizedBox(height: 16),
            Text(
              'نتیجه‌ای پیدا نشد.',
              style: TextStyle(
                color: AppColors.textGrey,
                fontSize: 15,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: results.map((card) {
        return BankCardWidget(
          card: card,
          onTap: () {
            openCardDetail(card);
          },
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text('جستجوی کارت‌ها'),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(18),
          child: Column(
            children: [
              buildHeader(),
              buildSearchBox(),
              SizedBox(height: 20),
              buildResults(),
            ],
          ),
        ),
      ),
    );
  }
}
