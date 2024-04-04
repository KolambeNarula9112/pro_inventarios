import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class OtpPageController extends GetxController {
  final TextEditingController otpController = TextEditingController();

  void verifyOtp() {
    // Implement your logic for verifying OTP here
    // You can access the OTP using otpController.text
    // For example, you can print the OTP to the console
    print('Verifying OTP: ${otpController.text}');
  }
}
