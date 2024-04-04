import 'package:fabioo/model/user.dart';
import 'package:fabioo/routes.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../services/auth.dart';

class ResetPageController extends GetxController {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  bool isPasswordVisible = true;

  Future<void> resetPassword() async {
    String newpassword = newPasswordController.text;
    String confirmpassword = confirmPasswordController.text;

    Auth authObj = Auth();
    if (newpassword.isNotEmpty && confirmpassword.isNotEmpty) {
      if (newpassword == confirmpassword) {
        final data = {
          // "newpassword": newpassword,
          // "confirmpassword": confirmpassword,
          "password": newpassword,
          "requestId": "65cb3c7d0ba4bf7828d74501",
        };

        try {
          final User user = await authObj.changepassword(
            data,
          );
          print("Password changed successfully");
          Get.toNamed(RoutesClass.home);
        } catch (e) {
          print("Error changing password: $e");
        }
      } else {
        print("Passwords do not match");
      }
    } else {
      print('Please enter both the new password and confirm password.');
    }
  }
}
