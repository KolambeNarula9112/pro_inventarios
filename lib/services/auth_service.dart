// lib/services/auth_service.dart

import 'package:get/get.dart';

class AuthService extends GetxService {
  Future<AuthService> init() async => this;
  final RxBool isAuthenticated = false.obs;
  final RxString authToken = ''.obs;
  void setIsPremium(bool newValue) {
    isAuthenticated.value = newValue;
  }

  void setAuthToken(String token) {
    authToken.value = token;
  }
}
