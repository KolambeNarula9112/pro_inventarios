import 'package:fabioo/clean_architecture/features/area_master/presentation/controllers/area_master_controller.dart';
import 'package:fabioo/clean_architecture/features/dependency_master/presentation/controllers/dependency_master_controller.dart';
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
    Get.put<ConnectivityService>(ConnectivityService(), permanent: true);
    Get.put(CharacteristicsMasterController());
    Get.put(SettingsController());
    Get.put(DependencyMasterController());
    Get.put(AreaMasterController());
  }
}
