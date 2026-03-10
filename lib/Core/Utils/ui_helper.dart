import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_todo_app/Config/app_theme.dart';
import 'package:flutter_todo_app/Core/Utils/hive_helper.dart';
import 'package:flutter_todo_app/Features/Auth/View/login_screen.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';

class UiHelper {
  // FORM FIELD
  static void tapout(dynamic event) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }

  //CHANGE FOCUS FIELD
  static void fieldFocusChange(
    BuildContext context,
    FocusNode currentFocus,
    FocusNode nextFocus,
  ) {
    currentFocus.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  //EMAIL VALIDATOR
  static bool isValidEmail(String email) {
    String emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    RegExp regex = RegExp(emailPattern);
    return regex.hasMatch(email);
  }

  //LOGOUT POPUP
  static void logoutPopup(BuildContext context, {bool fromguest = false}) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(7.r),
          ),
          backgroundColor: AppTheme.white,
          surfaceTintColor: AppTheme.white,
          title: Text(
            fromguest == true ? 'Confirm Login' : 'Confirm Logout',
            style: TextStyle(
              color: AppTheme.primaryColor,
              fontSize: 15.sp,
              fontFamily: 'Inter',
              fontVariations: [FontVariation('wght', 700)],
            ),
          ),
          content: Text(
            fromguest == true
                ? 'Are you sure, You want to login?'
                : 'Are you sure, You want to logout?',
            style: TextStyle(fontSize: 12.sp),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Close the dialog
              },
              child: Text(
                'Cancel',
                style: TextStyle(fontSize: 14.sp, color: AppTheme.black),
              ),
            ),
            SizedBox(width: 10.w),
            TextButton(
              onPressed: () async {
                await HiveHelper.deleteAll();
                Get.offAll(() => LoginScreen());
                UiHelper.showToast('Logout Successful');
              },
              child: Text(
                fromguest == true ? "Login" : "Logout",
                style: TextStyle(fontSize: 14.sp, color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  //EXIT POPUP
  static void exitPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(7.r),
          ),
          backgroundColor: AppTheme.white,
          surfaceTintColor: AppTheme.white,
          title: Text(
            'Confirm Exit',
            style: TextStyle(
              color: AppTheme.primaryColor,
              fontSize: 15.sp,
              fontFamily: 'Inter',
              fontVariations: [FontVariation('wght', 700)],
            ),
          ),
          content: Text(
            'Are you sure, You want to exit?',
            style: TextStyle(fontSize: 12.sp),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Close the dialog
              },
              child: Text(
                'Cancel',
                style: TextStyle(fontSize: 14.sp, color: AppTheme.black),
              ),
            ),
            SizedBox(width: 10.w),
            TextButton(
              onPressed: () {
                SystemNavigator.pop();
              },
              child: Text(
                "Exit",
                style: TextStyle(fontSize: 14.sp, color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  //TOAST MESSAGE
  static void showToast(String message, {Color bgColor = AppTheme.black}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: bgColor,
      textColor: AppTheme.white,
      fontSize: 14.sp,
    );
  }

  //SHOW LOADING DIALOG
  static void showLoadingDialog() {
    if (Get.isDialogOpen != true) {
      Get.dialog(
        const PopScope(
          canPop: false,
          child: Center(
            child: SpinKitThreeBounce(color: AppTheme.primaryColor, size: 30),
          ),
        ),
      );
    }
  }

  //CLOSE LOADING DIALOG
  static void closeLoadingDialog() =>
      Get.isDialogOpen == true ? Get.back() : null;

  //GREETINGS
  static String getGreeting() {
    int hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return "Good Morning!";
    } else if (hour >= 12 && hour < 16) {
      return "Good Afternoon!";
    } else if (hour >= 16 && hour < 20) {
      return "Good Evening!";
    } else {
      return "Good Night!";
    }
  }

  //EXCEPTION HANDLING
  static String getExceptionMessage(int code) {
    String message = "";
    switch (code) {
      case 503:
        message = "Server is busy right now.\nPlease try again later.";
        break;
      case 500:
        message = "Internal Server Error.\nPlease try again later.";
        break;
      case 502:
        message = "Internal Server Error.\nPlease try again later.";
        break;
      default:
        message = "Something went wrong.\nPlease try again later.";
    }
    return message;
  }

  static String getMsgFromException(dynamic error) {
    final message = error.toString().replaceFirst('Exception: ', '');
    return message;
  }

  //GUEST LOGIN POPUP
  static void guestPopup() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(7.r),
        ),
        backgroundColor: AppTheme.white,
        surfaceTintColor: AppTheme.white,
        title: Text(
          'Login Required',
          style: TextStyle(
            color: AppTheme.primaryColor,
            fontSize: 15.sp,
            fontFamily: 'Inter',
            fontVariations: [FontVariation('wght', 700)],
          ),
        ),
        content: Text(
          'Please log in to enjoy the full app experience.',
          style: TextStyle(fontSize: 14.sp),
        ),
        actions: [
          TextButton(
            onPressed: () {
              closeLoadingDialog(); // Close the dialog
            },
            child: Text(
              'Cancel',
              style: TextStyle(fontSize: 14.sp, color: Colors.red),
            ),
          ),
          SizedBox(width: 10.w),
          TextButton(
            onPressed: () async {
              Get.offAll(() => LoginScreen());
            },
            child: Text(
              "Login",
              style: TextStyle(fontSize: 14.sp, color: AppTheme.primaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
