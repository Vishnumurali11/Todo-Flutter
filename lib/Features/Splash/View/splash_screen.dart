import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_todo_app/Config/app_theme.dart';
import 'package:flutter_todo_app/Core/Utils/hive_helper.dart';
import 'package:flutter_todo_app/Core/Utils/internet_service.dart';
import 'package:flutter_todo_app/Features/Auth/View/login_screen.dart';
import 'package:flutter_todo_app/Features/Home/View/home_screen.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), handleNavigation);
  }

  @override
  void dispose() {
    Get.put(InternetServices());
    super.dispose();
  }

  Future<void> handleNavigation() async {
    final isLoggedIn = await HiveHelper.readBool('isLoggedIn');
    if (isLoggedIn) {
      await loadUserData();
      Get.offAll(() => HomeScreen());
    } else {
      Get.offAll(() => LoginScreen());
    }
  }

  Future<void> loadUserData() async {
    final user = await HiveHelper.getUserDetail();
    log(jsonEncode(user));
    // Constants.mobile = user.mobileNumber ?? '';
    // Constants.name = '${user.name ?? ''} ${user.lastName ?? ''}';
    // Constants.email = user.email ?? '';
    // Constants.apartment.value = user.apartmentName ?? '';
    // Constants.step = user.step ?? 0;
    // Constants.isprofile.value = user.profileImage ?? '';
    // Constants.appSubscriptionStatus = user.subscriptionStatus ?? 0;
    // Constants.verifiedStatus = user.verifiedStatus ?? 0;
    // Constants.subscriptionId = user.currentSubscriptionId ?? 0;
    // Constants.waterSaved = user.savedWater ?? 0;
    // Constants.noOfWashes = user.completedServiceCount ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: AppTheme.primaryColor,
          body: Center(
            child: Text(
              'Flutter Todo',
              style: TextStyle(
                color: AppTheme.white,
                fontSize: 40.sp,
                fontVariations: [FontVariation('wght', 900)],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
