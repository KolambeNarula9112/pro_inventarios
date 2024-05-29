import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Case {
  static late SharedPreferences prefs;

  Future<SharedPreferences> openBox(String boxName) async {
    prefs = await SharedPreferences.getInstance();
    return prefs;
  }

  Case box() {
    return this;
  }

  Future<bool> del(String key) async => await prefs.remove(key);

  Future<bool> put(String key, dynamic value) async {
    return await prefs.setString(key, jsonEncode(value));
  }

  dynamic get(String key, {dynamic defaultValue}) {
    final String? str = prefs.getString(key);
    if (str == null && defaultValue != null) {
      return defaultValue;
    } else {
      if (str != null) return jsonDecode(str);
      return null;
    }
  }
}

// ignore: non_constant_identifier_names
final Case Hand = Case();
