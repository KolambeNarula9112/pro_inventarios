import 'package:fabioo/api_path.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_remote_datasource.dart';
import 'package:fabioo/clean_architecture/features/dependency_master/data/model/dependency_master_model.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../domain/entity/dependency_master.dart';

class DependencyMasterController extends GetxController {
  late final List<DependencyMaster> depMaster;

  @override
  void onInit() {
    getDependencyMaster();
    super.onInit();
  }

  getDependencyMaster() async {
    const String endpoint =
        '${Constants.proInventariosBaseAPI}${APIPath.getDependencyMaster}';
    final http.Client client = http.Client();
    final dto = GenericRemoteDatasourceImplementation(client: client);
    List<DependencyMaster> dm = await dto.getRequest<DependencyMasterModel>(endpoint, '',
        responseDataKey: 'dependencyMasters');
    dm.sort((a, b) => a.name.compareTo(b.name));
    depMaster = dm;
  }
}
