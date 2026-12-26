import 'package:flutter/material.dart';

import '../services/service_locator.dart';
import '../utils/app_colors.dart';

class NfcScreen extends StatefulWidget {
  NfcScreen({super.key});

  @override
  State<NfcScreen> createState() {
    return _NfcScreenState();
  }
}

class _NfcScreenState extends State<NfcScreen> {
  bool loading = true;
  bool scanning = false;

  bool available = false;
  bool enabled = false;
  String message = '';
  String tagId = '';
  String technologies = '';

  @override
  void initState() {
    super.initState();
    checkStatus();
  }

  Future<void> checkStatus() async {
    Map<String, dynamic> result =
        await ServiceLocator.nfcPresenter.checkNfcStatus();

    if (mounted) {
      setState(() {
        available = result['available'] == true;
        enabled = result['enabled'] == true;
        message = result['message']?.toString() ?? '';
        tagId = result['tagId']?.toString() ?? '';
        technologies = result['technologies']?.toString() ?? '';
        loading = false;
      });
    }
  }

  Future<void> scanNfc() async {
    setState(() {
      scanning = true;
    });

    Map<String, dynamic> result =
        await ServiceLocator.nfcPresenter.startNfcScan();

    if (mounted) {
      setState(() {
        available = result['available'] == true;
        enabled = result['enabled'] == true;
        message = result['message']?.toString() ?? '';
        tagId = result['tagId']?.toString() ?? '';
        technologies = result['technologies']?.toString() ?? '';
        scanning = false;
      });
    }
  }

  Widget buildStatusCard() {
    IconData icon = available && enabled ? Icons.nfc : Icons.info;
    Color color = available && enabled ? AppColors.success : AppColors.warning;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 75,
            color: color,
          ),
          SizedBox(height: 18),
          Text(
            available && enabled ? 'NFC آماده است' : 'وضعیت NFC',
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 14,
              height: 1.7,
            ),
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
      margin: EdgeInsets.only(top: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(
              value.isEmpty ? '-' : value,
              style: TextStyle(
                color: AppColors.textGrey,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildScanButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: scanning
            ? null
            : () {
                scanNfc();
              },
        icon: scanning
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Icon(Icons.sensors),
        label: Text(
          scanning ? 'در حال بررسی...' : 'شروع بررسی NFC',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  Widget buildHelpBox() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 18),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        'در emulator معمولاً NFC واقعی وجود ندارد. روی گوشی واقعی، اگر NFC روشن باشد، برنامه وضعیت آن را تشخیص می‌دهد.',
        style: TextStyle(
          color: AppColors.primaryDark,
          fontSize: 13,
          height: 1.6,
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
          title: Text('خواندن NFC'),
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
                  children: [
                    buildStatusCard(),
                    SizedBox(height: 16),
                    buildScanButton(),
                    buildInfoTile(
                      title: 'قابل پشتیبانی',
                      value: available ? 'بله' : 'خیر',
                      icon: Icons.check_circle,
                    ),
                    buildInfoTile(
                      title: 'فعال بودن NFC',
                      value: enabled ? 'بله' : 'خیر',
                      icon: Icons.settings,
                    ),
                    buildInfoTile(
                      title: 'شناسه تگ',
                      value: tagId,
                      icon: Icons.tag,
                    ),
                    buildInfoTile(
                      title: 'تکنولوژی‌ها',
                      value: technologies,
                      icon: Icons.memory,
                    ),
                    buildHelpBox(),
                  ],
                ),
              ),
      ),
    );
  }
}
