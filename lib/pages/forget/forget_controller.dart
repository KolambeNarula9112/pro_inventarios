import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ForgetPageController extends GetxController {
  final TextEditingController emailController = TextEditingController();

  void resetPassword() {
    // Implement your logic for resetting password here
    // You can access the email using emailController.text
    // For example, you can print the email to the console
    print('Resetting password for email: ${emailController.text}');
  }
}