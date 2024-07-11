import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// const underscore = '_';

/// storage keys.
abstract class _Keys {
  static const String authToken = 'auth_token';
  static const String authUserId = 'auth_user_id';
  static const String authUserEntityId = 'auth_user_entity_id';
  // static const String bgLog = 'bg_log';
  // static const String syncStatus = 'sync_status';
  // static const String syncCurrentStatus = 'sync_current_status';
}

class StorageService extends GetxService {
  static StorageService get() => Get.find();

  String? inspectionId;

  late GetStorage _box;
  // for individual inspection storage using inspection id
  // Future<StorageService> initInspection(String inspectionIdP) async {
  //   inspectionId = inspectionIdP;
  //   _box = GetStorage(inspectionIdP);
  //   await _box.initStorage;
  //   return this;
  // }

  // for global static storage using static get()
  Future<StorageService> initStorage() async {
    _box = GetStorage('pro_inventarios_storage');
    await _box.initStorage;
    return this;
  }

  String? get authToken => _box.read(_Keys.authToken);
  set authToken(String? value) => _write(_Keys.authToken, value);

  String? get authUserId => _box.read(_Keys.authUserId);
  set authUserId(String? value) => _write(_Keys.authUserId, value);

  String? get authUserEntityId => _box.read(_Keys.authUserEntityId);
  set authUserEntityId(String? value) => _write(_Keys.authUserEntityId, value);

  // String? get syncStatus => _box.read(_Keys.syncStatus);
  // set syncStatus(String? value) => _write(_Keys.syncStatus, value);

  // String? get syncCurrentStatus => _box.read(_Keys.syncCurrentStatus);
  // set syncCurrentStatus(String? value) =>
  //     _write(_Keys.syncCurrentStatus, value);

  void reset() => _box.erase();
  void _write<T>(String key, T value) {
    value == null ? _box.remove(key) : _box.write(key, value);
  }

  //void resetLog() => _box.remove(_Keys.bgLog);

  //static void log(String value) {
  // String? get getLog => _box.read(_Keys.bgLog);
  // Future<void> log(String? value) async {
  //   String? log = _box.read(_Keys.bgLog);
  //   if (log != null) {
  //     return await _box.write(_Keys.bgLog, '$log\n$value');
  //   } else {
  //     return await _box.write(_Keys.bgLog, value);
  //   }
  // }

  // Future<void> pl(String key, String? value) async {
  //   String? log = _box.read('$key$underscore${_Keys.bgLog}');
  //   if (log != null) {
  //     //return await _box.write('$key$underscore${_Keys.bgLog}', '$log\n$value');
  //     return await _box.write('$key$underscore${_Keys.bgLog}', value);
  //   } else {
  //     return await _box.write('$key$underscore${_Keys.bgLog}', value);
  //   }
  // }

  // String? gl(String key) {
  //   return _box.read('$key$underscore${_Keys.bgLog}');
  // }
}
