import 'package:get/get.dart';

class Debug {
  static bool devMode = true;
  static const red = "\x1B[31m";
  static const green = "\x1B[32m";
  static const blue = "\x1B[34m";
  static const yellow = "\x1B[33m";
  static const magenta = "\x1B[35m";
  static const cyan = "\x1B[46m";
  static const white = "\x1B[47m";

  Debug(String identifier, [Object? value = "~~~"]) {
    if (devMode) {
      DateTime currentDate = DateTime.now();
      Get.log("$green$identifier~~~$currentDate$green");
      print("$green$identifier~~~$value$green");
    }
  }
  static void info(String identifier) {
    DateTime currentDate = DateTime.now();
    if (devMode) Get.log("$magenta$identifier~~~$currentDate$magenta");
  }

  static void bLog(String identifier) {
    DateTime currentDate = DateTime.now();
    if (devMode) Get.log("$white$identifier~~~$currentDate$white");
  }
}
// Black:   \x1B[30m
// Red:     \x1B[31m
// Green:   \x1B[32m
// Yellow:  \x1B[33m
// Blue:    \x1B[34m
// Magenta: \x1B[35m
// Cyan:    \x1B[36m
// White:   \x1B[37m
// Reset:   \x1B[0m