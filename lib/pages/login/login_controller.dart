import 'package:fabioo/model/user.dart';
import 'package:fabioo/pages/inspectorpage/inspector_page.dart';
import 'package:fabioo/services/auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = true;

  void signIn() async {
    String email = emailController.text;
    String password = passwordController.text;
    Auth authObj = Auth();
    if (email.isNotEmpty && password.isNotEmpty && password.length == 3) {
      // Save user data to Hive
      // User user = User()
      //   ..email = email
      //   ..password = password;
      // await UserRepository.saveUser(user);

      // Navigate to the next page or perform other actions
     final data = {
          "email": email,
          "password": password
     };
     final User user = await authObj.login(data);
      print(user.name);
      Get.to(() => Inspector());
    } else {
      // Show an error message or perform other actions for invalid password length
      print("Invalid password length");
    }
  }

  void checkStoredUser() async {
    // User? storedUser = await UserRepository.getUser();
    // if (storedUser != null) {
    //   Get.off(
    //     () =>  Inspector(),
    //   );
    // }
  }

  @override
  void onInit() {
    super.onInit();
    checkStoredUser();
  }
}
