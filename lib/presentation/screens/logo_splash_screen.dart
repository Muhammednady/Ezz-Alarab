import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_images_path.dart';
import '../../constants/app_pages_names.dart';
import '../../core/classes/cache_helper.dart';

class LogoSplashScreen extends StatefulWidget {
  const LogoSplashScreen({super.key});

  @override
  State<LogoSplashScreen> createState() => _LogoSplashScreenState();
}

class _LogoSplashScreenState extends State<LogoSplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer(); // only navigation logic
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 2), () async {
      if (!mounted) return;

      final token = await CacheHelper.getAuthToken();
      final isVerified = await CacheHelper.getVerification() ?? false;
      final isValidToken = token != null && token.isNotEmpty;
       log("isVerified===>>>$isVerified");
       log("isValidToken=====>>>$isValidToken");
      if (!mounted) return;

      if (isValidToken && isVerified) {
        Navigator.of(context).pushReplacementNamed(
          AppPagesNames.HOMEPAGE,
          arguments: CacheHelper.getRole() ?? false,
        );
      } else {
        Navigator.of(context).pushReplacementNamed(AppPagesNames.SPLASH);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: FadeIn(
          duration: const Duration(milliseconds: 500),
          child: ZoomIn(
            duration: const Duration(milliseconds: 1200),
            from: 2.5,
            child: ElasticIn(
              duration: const Duration(milliseconds: 1500),
              delay: const Duration(milliseconds: 800),
              child: Image.asset(
                AppImages.splash,
                width: 100,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
