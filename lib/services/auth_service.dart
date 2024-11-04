// lib/services/auth_service.dart

import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/model/user.dart';

import 'package:fabioo/services/storage_service.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {
  @override
  Future<AuthService> init(String? authToken) async {
    String? token = authToken ?? StorageService.get().authToken;
    String? userId = StorageService.get().authUserId;
    String? entityId = StorageService.get().authUserEntityId;
    if (token != null &&
        token.isNotEmpty &&
        userId != null &&
        userId.isNotEmpty &&
        entityId != null &&
        entityId.isNotEmpty) {
      setIsAuthenticated(true);
      setAuthToken(token);
      setAuthUserId(userId);
      setAuthUserEntityId(entityId);
    }
    return this;
  }

  final RxBool isAuthenticated = false.obs;
  final RxString authToken = ''.obs;
  final RxString authUserId = ''.obs;
  final RxString authEntityId = ''.obs;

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

  void setAuthUserEntityId(String entityId) {
    authEntityId.value = entityId;
    StorageService.get().authUserEntityId = entityId;
  }
}
