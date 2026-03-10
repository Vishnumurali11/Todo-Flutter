import 'package:flutter_todo_app/Core/Utils/hive_helper.dart';
import 'package:flutter_todo_app/Core/Utils/ui_helper.dart';
import 'package:flutter_todo_app/Features/Auth/View/login_screen.dart';
import 'package:get/get.dart';

class AuthHelper {
  static Future<void> logoutApp(String? message, {bool expired = false}) async {
    if ((message != null || message != '') && expired) {
      UiHelper.showToast(
        message ?? 'Session Expired. Please login again to continue.',
      );
    } else {
      UiHelper.showToast(message ?? 'Please login again to continue.');
    }
    await HiveHelper.deleteAll();
    Get.offAll(() => LoginScreen());
  }
}
