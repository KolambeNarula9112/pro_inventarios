import 'package:fabioo/model/inspections_model.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:fabioo/services/api_path.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class InspectorController extends GetxController {

  InspectionModels? inspectionModels;
  final int index;

  InspectorController(this.index);

  getInspections() async{
    APICalls apiCalls =APICalls(path: APIPath.getInspections, body: {});
    dynamic response = await apiCalls.getData(withHeader: true);
    if (response != null){
      inspectionModels = InspectionModels.fromJson(response);
      inspectionModels?.inspection = (inspectionModels?.inspection ?? []).where((inspection) {
        if(index ==0 ) {
          return true;
        } else if(index==1) {
          return inspection.status == 'Finalized';
        } else if(index == 2) {
          return true;
        }
        return false;
      }).toList();
      update();
    } else {
      print('=====Error while fetching Inspections');
    }
  }
}