import 'package:fabioo/pages/inspectorpage/inspector_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../model/login.dart';
import '../../save_data.dart';

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = true;

  void signIn() async {
    String email = emailController.text;
    String password = passwordController.text;

    if (email.isNotEmpty && password.isNotEmpty && password.length == 6) {
      // Save user data to Hive
      User user = User()
        ..email = email
        ..password = password;
      await UserRepository.saveUser(user);

      // Navigate to the next page or perform other actions
      Get.to(() => Inspector());
    } else {
      // Show an error message or perform other actions for invalid password length
      print("Invalid password length");
    }
  }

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
}

