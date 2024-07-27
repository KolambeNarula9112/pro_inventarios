import 'package:fabioo/api_path.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_remote_datasource.dart';
import 'package:fabioo/clean_architecture/features/area_master/data/domain/area_master_model.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../domain/entity/area_master.dart';

class AreaMasterController extends GetxController {
  late final List<AreaMaster> areaMaster;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  getAreaMaster() async {
    const String endpoint =
        '${Constants.proInventariosUploadsBaseAPI}${APIPath.getAreaMaster}';
    final http.Client client = http.Client();
    final dto = GenericRemoteDatasourceImplementation(client: client);
    areaMaster = await dto.getRequest<AreaMasterModel>(endpoint, '',
        responseDataKey: 'areaMasters');
    Debug('area_master', areaMaster);
  }
}
