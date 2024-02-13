import 'package:fabioo/model/user.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../services/auth.dart';
import '../inspectorpage/inspector_page.dart';

class ForgetPageController extends GetxController {
  final TextEditingController emailController = TextEditingController();

  void resetPassword() async {
    String email = emailController.text;
    Auth authObj = Auth();
    if (email.isNotEmpty) {
      final data = {
        "email": email,
      };
      final User user = await authObj.requestresetpassword(data);
      print(user.status);
      Get.toNamed(RoutesClass.resetPage);
    } else {
      print("Invalid email");
    }
  }
}
