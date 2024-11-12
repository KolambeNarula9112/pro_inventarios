import 'package:get/get.dart';
import 'package:logging/logging.dart';

class Debug {
  static bool isAndroidStudio = true;
  static bool devMode = true;
  static const bool useColor = false;
  static const red = useColor ? "\x1B[31m" : '';
  static const green = useColor ? "\x1B[32m" : '';
  static const blue = useColor ? "\x1B[34m" : '';
  static const yellow = useColor ? "\x1B[33m" : '';
  static const magenta = useColor ? "\x1B[35m" : '';
  static const cyan = useColor ? "\x1B[46m" : '';
  static const white = useColor ? "\x1B[47m" : '';
  static const ending = useColor ? "\x1B[0m" : '';

  static void list(String identifier, List<dynamic> data) {
    data.map((e) => Debug(identifier, e.toJson())).toList();
  }

  Debug(String identifier, [Object? value = "~~~"]) {
    if (devMode) {
      DateTime currentDate = DateTime.now();
      if (isAndroidStudio) {
        Logger log = Logger("pro_logger");
        log.info("$identifier~~~$value~~~$currentDate");
      } else {
        Get.log("$green$identifier~~~$currentDate$ending");
        print("$green$identifier~~~$value$ending");
      }
    }
  }

  static void info(String identifier) {
    if (devMode) {
      DateTime currentDate = DateTime.now();
      if (isAndroidStudio) {
        Logger log = Logger("pro_logger");
        log.severe("$identifier~~~$currentDate");
      } else {
        Get.log("$magenta$identifier~~~$currentDate$ending");
      }
    }
  }

  static void bLog(String identifier) {
    DateTime currentDate = DateTime.now();
    if (devMode) {
      if (isAndroidStudio) {
      } else {
        Get.log("$white$identifier~~~$currentDate$ending");
      }
    }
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
