// lib/middlewares/premium_guard.dart

import 'package:fabioo/routes.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthGuard extends GetMiddleware {
  final authService = Get.find<AuthService>();

  @override
  RouteSettings? redirect(String? route) {
    return authService.isAuthenticated.value
        ? null
        : const RouteSettings(name: RoutesClass.home2);
  }
}
