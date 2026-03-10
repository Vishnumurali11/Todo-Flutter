import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  //<!------------------------ COLORS --------------------->
  static const Color primaryColor = Color(0xFF522E91);
  static const Color scaffoldColor = Color(0xffffffff);
  static const Color white = Color(0xffffffff);
  static const Color black = Color(0xff000000);
  static const Color tfBorder = Color(0xffD9D9D9);
  static const Color hintColor = Color(0xFF616161);
  static const Color submitButtonColor = Color(0xff72BF44);
  static const Color searchColor = Color(0xff2B2B2B);
  static const Color notificationMessage = Color(0xff888888);
  static const Color notificationDate = Color(0xffA2A2A2);
  static const Color unselectedTab = Color(0xff909090);
  static const Color viewOrderBorder = Color(0xffEAEAEA);
  static const Color deleteRed = Color(0xFFFF0000);

  static const Color descriptionBorder = Color(0xFFD6D6D6);
  static const Color subscriptionBorder = Color(0xFFE4E4E4);
  static const Color endColor = Color(0xFFF60404);
  static const Color bookingFieldColor = Color(0xFF8F92A1);
  static const Color subscribeHead = Color(0xFF818181);
  static const Color subscribeDivider = Color(0xFFE8ECF2);
  static const Color dialogSub = Color(0xFF3F3F3F);
  static const Color bookingShadow = Color(0xFFC4C4C4);
  static const Color dateBg = Color(0xFF8A19D6);
  static const Color paidColor = Color(0xFF7B7B7B);
  static const Color paidDivider = Color(0xFFD2CBCB);
  static const Color progressColor = Color(0xFFFD6B22);
  static const Color tabBarDivider = Color(0xFFE3E3E3);
  static const Color cancelled = Color(0xFFFF0037);
  static const Color apartmentHint = Color(0xFF6B6B6B);

  //<!------------------------ GRADIENT --------------------->
  static const Gradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xffF4790D), Color(0xffFA930F), Color(0xFFF4790D)],
  );

  //<!------------------------ APP THEME --------------------->
  static ThemeData theme() {
    return ThemeData(
      fontFamily: 'DMSans',
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: white,
      ),
      useMaterial3: true,
      scaffoldBackgroundColor: scaffoldColor,
      inputDecorationTheme: const InputDecorationTheme(),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        surfaceTintColor: primaryColor,
        titleTextStyle: TextStyle(
          fontFamily: 'DMSans',
          color: Colors.black,
          fontVariations: [FontVariation('wght', 600)],
        ),
      ),
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 24.sp,
          fontVariations: [FontVariation('wght', 500)],
          color: Colors.black,
        ),
        labelMedium: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 13.sp,
          fontVariations: [FontVariation('wght', 500)],
          color: Colors.black,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 15.sp,
          fontVariations: [FontVariation('wght', 500)],
          color: Colors.black,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'DMSans',
          color: Colors.black,
          fontSize: 14.sp,
          fontVariations: [FontVariation('wght', 400)],
        ),
      ),
      dividerTheme: DividerThemeData(color: Colors.grey.shade300),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          overlayColor: WidgetStateColor.resolveWith((Set<WidgetState> states) {
            if (states.contains(WidgetState.pressed)) {
              return Colors.transparent;
            }
            return Colors.transparent; // Default splash
          }),
          textStyle: TextStyle(fontFamily: 'DMSans', color: black),
          padding: EdgeInsets.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: Size.zero,
        ),
      ),
    );
  }
}

//<!------------------------ TEXTFIELD THEME --------------------->
extension CustomAuthThemes on ThemeData {
  InputDecorationThemeData get authTheme => inputDecorationTheme.copyWith(
    fillColor: AppTheme.white,
    filled: true,
    labelStyle: TextStyle(
      fontSize: 14.sp,
      fontFamily: 'DMSans',
      fontVariations: [FontVariation('wght', 400)],
      color: AppTheme.black.withValues(alpha: 0.40),
    ),
    floatingLabelStyle: TextStyle(
      fontSize: 14.sp,
      fontFamily: 'DMSans',
      fontVariations: [FontVariation('wght', 400)],
      color: AppTheme.primaryColor,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: AppTheme.tfBorder),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: AppTheme.primaryColor),
    ),
  );
}

//<!------------------------ DESCRIPTION TEXTFIELD THEME --------------------->
extension DescriptionThemes on ThemeData {
  InputDecorationThemeData get descriptionTheme =>
      inputDecorationTheme.copyWith(
        fillColor: AppTheme.white,
        filled: true,
        hintStyle: TextStyle(
          fontSize: 14.sp,
          fontFamily: 'DMSans',
          fontVariations: [FontVariation('wght', 500)],
          color: AppTheme.hintColor,
        ),
        floatingLabelStyle: TextStyle(
          fontSize: 14.sp,
          fontFamily: 'DMSans',
          fontVariations: [FontVariation('wght', 500)],
          color: AppTheme.primaryColor,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppTheme.descriptionBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppTheme.primaryColor),
        ),
      );
}

//<!------------------------ BOOKING TEXTFIELD THEME --------------------->
extension BookingThemes on ThemeData {
  InputDecorationThemeData get bookingTheme => inputDecorationTheme.copyWith(
    fillColor: AppTheme.bookingFieldColor.withValues(alpha: 0.05),
    filled: true,
    hintStyle: TextStyle(
      fontSize: 14.sp,
      fontFamily: 'DMSans',
      fontVariations: [FontVariation('wght', 400)],
      color: AppTheme.black,
    ),
    floatingLabelStyle: TextStyle(
      fontSize: 14.sp,
      fontFamily: 'DMSans',
      fontVariations: [FontVariation('wght', 400)],
      color: AppTheme.primaryColor,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: AppTheme.white),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: AppTheme.primaryColor),
    ),
  );
}

//<!------------------------ APARTMENT TEXTFIELD THEME --------------------->
extension CustomApartmentThemes on ThemeData {
  InputDecorationThemeData get apartmentTheme => inputDecorationTheme.copyWith(
    fillColor: AppTheme.white,
    filled: true,
    labelStyle: TextStyle(
      fontSize: 14.sp,
      fontFamily: 'DMSans',
      fontVariations: [FontVariation('wght', 400)],
      color: AppTheme.apartmentHint,
    ),
    floatingLabelStyle: TextStyle(
      fontSize: 14.sp,
      fontFamily: 'DMSans',
      fontVariations: [FontVariation('wght', 400)],
      color: AppTheme.primaryColor,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: BorderSide(color: AppTheme.tfBorder),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: BorderSide(color: AppTheme.primaryColor),
    ),
  );
}
