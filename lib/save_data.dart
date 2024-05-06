// user_repository.dart

import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/pages/login/login_page.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import 'model/login.dart';

class UserRepository {
  static const String _boxName = 'userBox';

  static Future<void> saveUser(User user) async {
    var box = await Hive.openBox<User>(_boxName);
    await box.put('user', user);
  }

  static Future<User?> getUser() async {
    var box = await Hive.openBox<User>(_boxName);
    return box.get('user');
  }

  static Future<void> singOut(context) async {
    final authService = Get.find<AuthService>();
    if (authService.isAuthenticated.value) {
      authService.setAuthToken('');
      authService.setIsAuthenticated(false);
      Get.offAndToNamed(RoutesClass.home);
    }
    /*
    // Check if the box is already open
    if (!Hive.isBoxOpen(_boxName)) {
      await Hive.openBox<User>(_boxName);
    }

    // Get the box
    var box = Hive.box<User>(_boxName);

    // Clear the data in the box
    await box.clear();

    // Close the box
    await box.close();

    nextScreenReplacement(context, LoginPage());
    */
  }
}
