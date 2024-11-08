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
    getAreaMaster();
    super.onInit();
  }

  getAreaMaster() async {
    const String endpoint =
        '${Constants.proInventariosBaseAPI}${APIPath.getAreaMaster}';
    final http.Client client = http.Client();
    final dto = GenericRemoteDatasourceImplementation(client: client);
   List<AreaMaster>  am = await dto.getRequest<AreaMasterModel>(endpoint, '',
        responseDataKey: 'areaMasters');
    am.sort((a, b) => a.name.compareTo(b.name));
    areaMaster = am;
  }
}
