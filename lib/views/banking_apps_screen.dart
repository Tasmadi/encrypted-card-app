import 'package:flutter/material.dart';

import '../services/service_locator.dart';
import '../utils/app_colors.dart';

class BankingAppsScreen extends StatefulWidget {
  BankingAppsScreen({super.key});

  @override
  State<BankingAppsScreen> createState() {
    return _BankingAppsScreenState();
  }
}

class _BankingAppsScreenState extends State<BankingAppsScreen> {
  bool loading = true;
  List<Map<String, dynamic>> apps = [];

  @override
  void initState() {
    super.initState();
    loadApps();
  }

  Future<void> loadApps() async {
    List<Map<String, dynamic>> result =
        await ServiceLocator.bankingAppPresenter.getInstalledBankingApps();

    if (mounted) {
      setState(() {
        apps = result;
        loading = false;
      });
    }
  }

  Future<void> openApp(Map<String, dynamic> app) async {
    String packageName = app['packageName']?.toString() ?? '';

    bool result =
        await ServiceLocator.bankingAppPresenter.openBankingApp(packageName);

    if (!result) {
      showMessage('امکان باز کردن این برنامه وجود ندارد.');
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          textDirection: TextDirection.rtl,
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(
            Icons.account_balance,
            color: AppColors.primary,
            size: 34,
          ),
          SizedBox(width: 14),
          Expanded(
            child: Text(
              'این صفحه چند اپلیکیشن بانکی معروف را روی دستگاه بررسی می‌کند و در صورت نصب بودن، امکان باز کردن آن‌ها را می‌دهد.',
              style: TextStyle(
                color: AppColors.primaryDark,
                fontSize: 13,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildAppTile(Map<String, dynamic> app) {
    bool installed = app['installed'] == true;
    String name = app['name']?.toString() ?? '';
    String packageName = app['packageName']?.toString() ?? '';

    return Container(
      margin: EdgeInsets.only(top: 12),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: installed ? AppColors.primaryLight : Color(0xfff3f4f6),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              installed ? Icons.check_circle : Icons.cancel,
              color: installed ? AppColors.success : AppColors.textGrey,
            ),
          ),
          SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    packageName,
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8),
          ElevatedButton(
            onPressed: installed
                ? () {
                    openApp(app);
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              disabledBackgroundColor: Color(0xffe5e7eb),
              disabledForegroundColor: AppColors.textGrey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              installed ? 'باز کردن' : 'نصب نیست',
              style: TextStyle(
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildEmptyBox() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 18),
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(
            Icons.apps,
            size: 70,
            color: AppColors.textGrey,
          ),
          SizedBox(height: 14),
          Text(
            'اطلاعاتی برای نمایش وجود ندارد.',
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBody() {
    if (loading) {
      return Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(18),
      child: Column(
        children: [
          buildHeader(),
          SizedBox(height: 8),
          if (apps.isEmpty) buildEmptyBox(),
          ...apps.map((app) {
            return buildAppTile(app);
          }),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text('اپلیکیشن‌های بانکی'),
        ),
        body: buildBody(),
      ),
    );
  }
}
