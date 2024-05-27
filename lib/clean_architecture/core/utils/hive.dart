import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Hive {
  static SharedPreferences? prefs;

  static Future<SharedPreferences?> openBox(String boxName) async {
    prefs = await SharedPreferences.getInstance();
    return prefs;
  }

  Future<bool> put(String key, dynamic value) async {
    return await prefs!.setString(key, jsonEncode(value));
  }

  dynamic get(String key, {dynamic defaultValue}) {
    final String? str = prefs!.getString(key);
    if (str == null && defaultValue != null) {
      return defaultValue;
    } else {
      return jsonDecode(str!);
    }
  }
}
