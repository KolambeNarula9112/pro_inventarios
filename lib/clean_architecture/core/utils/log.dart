import 'package:shared_preferences/shared_preferences.dart';

const underscore = '_';

/// storage keys.
abstract class _Keys {
  static const String syncLog = 'bg_log';
  static const String syncStatus = 'sync_status';
  static const String syncCurrentStatus = 'sync_current_status';
}

class Log {
  static Future<bool> ws(String key, String value) {
    return Log.write(key, _Keys.syncStatus, value);
  }

  static Future<String?> rs(String key) async {
    return read(key, _Keys.syncStatus);
  }

  static Future<bool> wcs(String key, String value) {
    return Log.write(key, _Keys.syncCurrentStatus, value);
  }

  static Future<String?> rcs(String key) async {
    return read(key, _Keys.syncCurrentStatus);
  }

  static Future<bool> wl(String key, String value) {
    return Log.write(key, _Keys.syncLog, value);
  }

  static Future<String?> rl(String key) async {
    return read(key, _Keys.syncLog);
  }

  static Future<bool> reset(String key) async {
    SharedPreferences box = await SharedPreferences.getInstance();

    await box.remove('$key$underscore${_Keys.syncStatus}');
    await box.remove('$key$underscore${_Keys.syncCurrentStatus}');
    return await box.remove('$key$underscore${_Keys.syncLog}');
  }

  static Future<bool> write(String key, String type, String value) async {
    SharedPreferences box = await SharedPreferences.getInstance();
    //await box.clear();
    String? log = box.getString('$key$underscore$type');
    if (log != null) {
      return await box.setString('$key$underscore$type', '$log\n$value');
      //return await box.write('$key$underscore$type', value);
    } else {
      return await box.setString('$key$underscore$type', value);
    }
  }

  static Future<String?> read(String key, String type) async {
    SharedPreferences box = await SharedPreferences.getInstance();
    await box.reload();
    return box.getString('$key$underscore$type');
  }
}
