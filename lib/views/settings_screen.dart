import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_strings.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});

  void logout(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.biometric,
      (route) {
        return false;
      },
    );
  }

  Widget buildProfileBox() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(
              Icons.security,
              size: 42,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 16),
          Text(
            AppStrings.appName,
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            AppStrings.appEnglishName,
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 14,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'نسخه آموزشی',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSecurityBox() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 16),
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lock,
                color: AppColors.primary,
              ),
              SizedBox(width: 10),
              Text(
                'وضعیت امنیت برنامه',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 14),
          buildSecurityItem('ورود امن با Biometric فعال است.'),
          buildSecurityItem('اطلاعات حساس کارت‌ها رمزنگاری می‌شوند.'),
          buildSecurityItem('داده‌ها در دیتابیس محلی دستگاه ذخیره می‌شوند.'),
          buildSecurityItem(
              'NFC و اپلیکیشن‌های بانکی از طریق Native Android بررسی می‌شوند.'),
        ],
      ),
    );
  }

  Widget buildSecurityItem(String text) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            color: AppColors.success,
            size: 18,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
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

  Widget buildInfoTile({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Container(
      margin: EdgeInsets.only(top: 12),
      child: ListTile(
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        leading: Icon(
          icon,
          color: AppColors.primary,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: AppColors.textGrey,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget buildLogoutButton(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 22),
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: () {
          logout(context);
        },
        icon: Icon(Icons.logout),
        label: Text(
          'خروج و قفل کردن برنامه',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.danger,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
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
          title: Text('تنظیمات'),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(18),
          child: Column(
            children: [
              buildProfileBox(),
              buildSecurityBox(),
              buildInfoTile(
                title: 'دیتابیس محلی',
                subtitle: 'ذخیره کارت‌ها با SQLite نیتیو اندروید',
                icon: Icons.storage,
              ),
              buildInfoTile(
                title: 'رمزنگاری',
                subtitle: 'رمزنگاری شماره کارت، CVV2 و یادداشت‌ها',
                icon: Icons.enhanced_encryption,
              ),
              buildInfoTile(
                title: 'قفل برنامه',
                subtitle: 'ورود با اثر انگشت یا قفل دستگاه',
                icon: Icons.fingerprint,
              ),
              buildLogoutButton(context),
            ],
          ),
        ),
      ),
    );
  }
}
