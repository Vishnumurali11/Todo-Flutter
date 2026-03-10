import 'dart:convert';
import 'dart:developer';

import 'package:flutter_todo_app/Common/Model/user_data.dart';
import 'package:hive/hive.dart';

class HiveHelper {
  static final storage = Hive.box('LOCAL_STORAGE');
  static Future write(String keyName, dynamic values) async {
    log('$keyName Saved $values');
    return await storage.put(keyName, values);
  }

  static Future read(String keyName) async {
    return await storage.get(keyName);
  }

  static Future writeBool(String keyName, bool value) async {
    await storage.put(keyName, value);
  }

  static Future<bool> readBool(String keyName) async {
    return storage.get(keyName, defaultValue: false);
  }

  static Future deleteAll() async {
    return await storage.clear();
  }

  static Future<UserData> getUserDetail() async {
    final userDetailStr = await HiveHelper.read('user_detail');
    final userDetailMap = jsonDecode(userDetailStr);
    log(userDetailStr.toString());
    return UserData.fromJson(Map<String, dynamic>.from(userDetailMap));
  }

  static Future<void> saveUserDetail(UserData user) async {
    final userDetailStr = jsonEncode(user.toJson());
    await HiveHelper.write('user_detail', userDetailStr);
  }
}
