import 'dart:convert';

import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/model/user.dart';
import 'package:fabioo/pages/inspectorPage/inspector_page.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/services/auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

//import '../../model/login.dart';
import '../../clean_architecture/core/utils/exception.dart';
import '../../save_data.dart';

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  RxBool isPasswordVisible = false.obs;
  RxString errorMessage = "".obs;
  RxBool rememberMe = false.obs;
  RxBool isSignInLoad = false.obs;


  @override
  void onInit() {
    // emailController.text = "abhishek@gmail.com";
    // passwordController.text = "123456";
    super.onInit();
    _loadUserCredentials();
  }

  void _loadUserCredentials() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    rememberMe.value = prefs.getBool('remember_me') ?? false;
    if (rememberMe.value) {
      emailController.text = prefs.getString('username') ?? '';
      passwordController.text = prefs.getString('password') ?? '';
    }
  }

  void signIn() async {
    String email = emailController.text;
    String password = passwordController.text;
    isSignInLoad.value = true;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (rememberMe.value) {
      await prefs.setBool('remember_me', true);
      await prefs.setString('username', email);
      await prefs.setString('password', password);
    } else {
      await prefs.setBool('remember_me', false);
      await prefs.remove('username');
      await prefs.remove('password');
    }
    Auth authObj = Auth();
    if (email.isNotEmpty && password.isNotEmpty && password.length >= 4) {
      final data = {"email": email, "password": password};
      try {
        final User user = await authObj.login(data);
      } catch (error) {
        if (error is ApiException) {
          errorMessage.value = jsonDecode(error.message)['message'];
        } else {
          errorMessage.value = error.toString();
        }
      }

      /* Done by Deepak
      // Save user data to Hive
      User user = User()
        ..email = email
        ..password = password;
      await UserRepository.saveUser(user);
      */
      // Navigate to the next page or perform other actions
      Get.offAndToNamed(RoutesClass.inspectorpage);
      //Get.to(() => const Inspector());
    } else {
      errorMessage.value = "Password must be least four characters long";
      // Show an error message or perform other actions for invalid password length
      print(errorMessage.value);
    }
    isSignInLoad.value = false;
  }
/* Done by Deepak
  void checkStoredUser() async {
    User? storedUser = await UserRepository.getUser();
    if (storedUser != null) {
      Get.off(
            () =>  Inspector(),
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
    checkStoredUser();
  }
  */
}
