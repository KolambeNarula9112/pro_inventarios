// user_repository.dart
import 'package:hive/hive.dart';

import 'model/login.dart';


class UserRepository {
  static const String _boxName = 'userBox';

  static Future<void> saveUser(User user) async {
    var box = await Hive.openBox<User>(_boxName);
    await box.put('user', user);
  }

  static Future<User?> getUser() async {
    var box = await Hive.openBox<User>(_boxName);
    return box.get('user');
  }
}
