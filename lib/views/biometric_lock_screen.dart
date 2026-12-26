import 'package:flutter/material.dart';

import '../services/service_locator.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_strings.dart';

class BiometricLockScreen extends StatefulWidget {
  BiometricLockScreen({super.key});

  @override
  State<BiometricLockScreen> createState() {
    return _BiometricLockScreenState();
  }
}

class _BiometricLockScreenState extends State<BiometricLockScreen> {
  bool loading = false;
  bool canUseBiometric = true;

  @override
  void initState() {
    super.initState();
    checkBiometric();
  }

  Future<void> checkBiometric() async {
    bool result = await ServiceLocator.biometricPresenter.canAuthenticate();

    if (mounted) {
      setState(() {
        canUseBiometric = result;
      });
    }
  }

  Future<void> loginWithBiometric() async {
    setState(() {
      loading = true;
    });

    bool result = await ServiceLocator.biometricPresenter.authenticate();

    if (mounted) {
      setState(() {
        loading = false;
      });
    }

    if (result && mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.cardList);
    } else {
      showMessage('احراز هویت انجام نشد.');
    }
  }

  void loginForEmulator() {
    Navigator.pushReplacementNamed(context, AppRoutes.cardList);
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

  Widget buildBiometricButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: loading
            ? null
            : () {
                loginWithBiometric();
              },
        icon: loading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Icon(Icons.fingerprint),
        label: Text(
          loading ? 'در حال بررسی...' : 'ورود با اثر انگشت / قفل دستگاه',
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

  Widget buildEmulatorButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: () {
          loginForEmulator();
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: BorderSide(
            color: AppColors.primary,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          'ورود آزمایشی در شبیه‌ساز',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget buildStatusBox() {
    String text = canUseBiometric
        ? 'قفل دستگاه یا اثر انگشت برای ورود قابل استفاده است.'
        : 'در شبیه‌ساز ممکن است Biometric فعال نباشد؛ برای تست از ورود آزمایشی استفاده کن.';

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 28),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            canUseBiometric ? Icons.verified_user : Icons.info,
            color: AppColors.primary,
          ),
          SizedBox(width: 12),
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

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.fingerprint,
                  size: 95,
                  color: AppColors.primary,
                ),
                SizedBox(height: 28),
                Text(
                  AppStrings.biometricTitle,
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  AppStrings.biometricDescription,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 14,
                    height: 1.7,
                  ),
                ),
                SizedBox(height: 24),
                buildStatusBox(),
                buildBiometricButton(),
                SizedBox(height: 12),
                buildEmulatorButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
