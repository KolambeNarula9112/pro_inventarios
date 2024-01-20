import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ResetPageController extends GetxController {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  bool isPasswordVisible = true;

  void resetPassword() {
    // Implement your logic for resetting the password here
    // You can access the new password and confirm password using
    // newPasswordController.text and confirmPasswordController.text
    // For example, you can print the passwords to the console
    print('New Password: ${newPasswordController.text}');
    print('Confirm Password: ${confirmPasswordController.text}');
  }
}
