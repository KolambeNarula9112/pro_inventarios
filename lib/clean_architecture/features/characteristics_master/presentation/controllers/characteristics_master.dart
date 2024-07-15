import 'package:fabioo/api_path.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_remote_datasource.dart';
import 'package:fabioo/clean_architecture/features/characteristics_master/data/model/characteristics_master_model.dart';
import 'package:fabioo/clean_architecture/features/characteristics_master/domain/entity/characteristics_master.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import '../../../../../utility/constants.dart';
import '../../../../core/utils/debugger.dart';

class CharacteristicsMasterController extends GetxController {
  late final List<CharacteristicsMaster> charMaster;
  @override
  void onInit() {
    getCharMaster();
    super.onInit();
  }

  getCharMaster() async {
    const String endpoint =
        '${Constants.proInventariosBaseAPI}${APIPath.getCharacteristicsMaster}';
    final http.Client client = http.Client();
    final dto = GenericRemoteDatasourceImplementation(client: client);
    charMaster = await dto.getRequest<CharacteristicsMasterModel>(endpoint, '',
        responseDataKey: 'characteristicMasters');
    Debug("characteristics_master", charMaster);
  }
}
