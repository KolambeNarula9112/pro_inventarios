import 'package:fabioo/model/inspections_model.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:fabioo/services/api_path.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
class InspectorController extends GetxController {

  // TextEditController
  TextEditingController propertyIdController = TextEditingController();
  TextEditingController surveyorNameController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  TextEditingController purposeController = TextEditingController();
  TextEditingController areaController = TextEditingController();
  TextEditingController furnishedController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController realTimeController = TextEditingController();
  TextEditingController cepController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController streetNumberController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController neighborhoodController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController dependencyDescriptionController = TextEditingController();
  // basicController
  TextEditingController fadeDescriptionsController = TextEditingController();

  InspectionModels? _inspectionModels;
  String? inspectionModelError;
  bool inspectionModelLoading = true;

  int _tabIndex = 0;
  int get tabIndex => _tabIndex;
  void setTabIndex(int i){
    _tabIndex = i;
    update();
  }

  List<Inspection>? get inProgressInspections {
    return _inspectionModels?.inspection?.where((element) => element.status == 'Assigned' || element.status == 'Accepted').toList();
  }

  List<Inspection>? get finalizedInspections {
    return _inspectionModels?.inspection?.where((element) => element.status == 'Finalized').toList();
  }

  List<Inspection>? get allInspections {
    return _inspectionModels?.inspection;
  }

  List<Inspection>? getInspections(){
    if (_tabIndex == 0){
      return inProgressInspections;
    } else if (_tabIndex == 1){
      return finalizedInspections;
    } else {
      return allInspections;
    }
  }

  Future<void> fetchInspections() async{
    APICalls apiCalls =APICalls(path: APIPath.getInspections, body: {});
    inspectionModelLoading = true;
    update();
    dynamic response = await apiCalls.getData(withHeader: true);
    if (response != null){
      _inspectionModels = InspectionModels.fromJson(response);
      inspectionModelError = null;
      inspectionModelLoading = false;
      update();
    } else {
      inspectionModelError = 'Error';
      inspectionModelLoading = false;
      update();
      print('=====Error while fetching Inspections');
    }
  }

  updateInspections(context,id,jsonUpdateData,) async {
    APICalls apiCalls = APICalls(path: '${APIPath.updateInspections}/$id', body:jsonUpdateData );
    inspectionModelLoading = true;
    update();
    dynamic response = await apiCalls.putData(withHeader: true);
    print(('updateME@@ ${response}'));
    if(response["status"] == "success") {
      // showSnackbar(context, response['message']);
      print('INSPECTION UPDATED: CALLING GETINSPECTIONS()');
      await fetchInspections().then((value) {
        inspectionModelError = null;
        inspectionModelLoading = false;
        update();
      });
    } else {
      print('ERROR:');
      inspectionModelError = 'ERROR';
      inspectionModelLoading = false;
      update();
    }
  }

  updateInspectionsAllDetails(context,id,jsonUpdateData, {filePath}) async {

    APICalls apiCalls = APICalls(path: '${APIPath.updateInspectionsDetails}/$id', listFile: filePath);
    inspectionModelLoading = true;
    update();
    dynamic response = await apiCalls.multipartPutListData(withHeader: true, multipartBody: jsonUpdateData);
    print(('updateME@@ ${response}'));
    if(response["status"] == "success") {
      await fetchInspections().then((value) {
        inspectionModelError = null;
        inspectionModelLoading = false;
        update();
      });
    } else {
      print('ERROR:');
      inspectionModelError = 'ERROR';
      inspectionModelLoading = false;
      update();
    }
  }



}