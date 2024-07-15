import 'package:fabioo/pages/settings/settings_controller.dart';
import 'package:fabioo/services/connectivity_service.dart';
import 'package:get/get.dart';

import '../../../features/characteristics_master/presentation/controllers/characteristics_master.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    injectService();
  }

  void injectService() {
    Get.put(CharacteristicsMasterController());
    Get.put(SettingsController());
  }
}
