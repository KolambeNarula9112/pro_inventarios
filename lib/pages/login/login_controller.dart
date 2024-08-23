import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/model/user.dart';
import 'package:fabioo/pages/inspectorPage/inspector_page.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/services/auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
//import '../../model/login.dart';
import '../../save_data.dart';

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = true;
  RxString errorMessage = "".obs;
  @override
  void onInit() {
    // emailController.text = "abhishek@gmail.com";
    // passwordController.text = "123456";
    super.onInit();
  }

  void signIn() async {
    String email = emailController.text;
    String password = passwordController.text;
    Auth authObj = Auth();
    if (email.isNotEmpty && password.isNotEmpty && password.length >= 4) {
      final data = {"email": email, "password": password};
      final User user = await authObj.login(data);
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
