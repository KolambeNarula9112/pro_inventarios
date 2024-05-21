// lib/services/auth_service.dart

import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/model/user.dart';

import 'package:fabioo/services/storage_service.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {
  @override
  Future<AuthService> init() async {
    String? token = StorageService.get().authToken;
    String? userId = StorageService.get().authUserId;
    if (token != null &&
        token.isNotEmpty &&
        userId != null &&
        userId.isNotEmpty) {
      setIsAuthenticated(true);
      setAuthToken(token);
      setAuthUserId(userId);
    }
    return this;
  }

  final RxBool isAuthenticated = false.obs;
  final RxString authToken = ''.obs;
  final RxString authUserId = ''.obs;

  void setIsAuthenticated(bool newValue) {
    isAuthenticated.value = newValue;
  }

  void setAuthUserId(String userId) {
    authUserId.value = userId;
    StorageService.get().authUserId = userId;
  }

  void setAuthToken(String token) {
    authToken.value = token;
    StorageService.get().authToken = token;
  }
}
