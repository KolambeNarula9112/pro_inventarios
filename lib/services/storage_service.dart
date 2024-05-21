import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// storage keys.
abstract class _Keys {
  static const String authToken = 'auth_token';
  static const String authUserId = 'auth_user_id';
}

class StorageService extends GetxService {
  static StorageService get() => Get.find();

  late GetStorage _box;

  @override
  Future<StorageService> init() async {
    _box = GetStorage('pro_inventarios_storage');
    await _box.initStorage;
    return this;
  }

  String? get authToken => _box.read(_Keys.authToken);
  set authToken(String? value) => _write(_Keys.authToken, value);

  String? get authUserId => _box.read(_Keys.authUserId);
  set authUserId(String? value) => _write(_Keys.authUserId, value);

  void reset() => _box.erase();
  void _write<T>(String key, T value) {
    value == null ? _box.remove(key) : _box.write(key, value);
  }
}
