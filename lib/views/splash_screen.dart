import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_strings.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() {
    return _SplashScreenState();
  }
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    goNext();
  }

  Future<void> goNext() async {
    await Future.delayed(Duration(seconds: 2));

    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.biometric);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/splash/q03_splash_logo_transparent.png',
                    width: 360,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: 40),
                  CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                  SizedBox(height: 16),
                  Text(
                    AppStrings.splashMessage,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textGrey,
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    'Educational demo',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xff9ca3af),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
