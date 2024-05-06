// lib/services/auth_service.dart

import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/services/storage_service.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {
  @override
  Future<AuthService> init() async {
    String? token = StorageService.get().authToken;
    if (token != null && token.isNotEmpty) {
      setIsAuthenticated(true);
      setAuthToken(token);
    }
    return this;
  }

  final RxBool isAuthenticated = false.obs;
  final RxString authToken = ''.obs;
  void setIsAuthenticated(bool newValue) {
    isAuthenticated.value = newValue;
  }

  void setAuthToken(String token) {
    authToken.value = token;
    StorageService.get().authToken = token;
  }
}
