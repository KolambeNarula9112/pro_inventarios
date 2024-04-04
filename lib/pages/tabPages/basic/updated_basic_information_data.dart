import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:get/get.dart';
import 'package:localstorage/localstorage.dart';


class   BasicInformationController extends GetxController{

  BasicInformation? _updatedFascade;
  BasicInformation? _updatedKeys;
  BasicInformation? _updatedElectricity;
  BasicInformation? _updatedWater;
  BasicInformation? _updatedGas;
  BasicInformation? _updatedLetterBox;
  BasicInformation? _updatedGarage;

  BasicInformation? get updatedFascade => _updatedFascade;
  BasicInformation? get updatedKeys => _updatedKeys;
  BasicInformation? get updatedElectricity => _updatedElectricity;
  BasicInformation? get updatedWater => _updatedWater;
  BasicInformation? get updatedGas => _updatedGas;
  BasicInformation? get updatedLetterBox => _updatedLetterBox;
  BasicInformation? get updatedGarage => _updatedGarage;

  upd() => update();

  reset(){
    _updatedFascade = null;
    _updatedKeys = null;
    _updatedElectricity = null;
    _updatedWater = null;
    _updatedGas = null;
    _updatedLetterBox = null;
    _updatedGarage = null;
  }

  void setUpdatedFascade(BasicInformation? updatedData){

    _updatedFascade = updatedData;
    if (_updatedFascade != null && _updatedFascade!.metertype == null){
      _updatedFascade!.metertype = 'Fascade';
    }
    print('UPDATING FASCADE ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1} ${updatedData?.description}');
  }

  void setUpdatedKeys(BasicInformation? updatedData){
    _updatedKeys = updatedData;
    update();
  }

  void setUpdatedElectricity(BasicInformation? updatedData){
    _updatedElectricity = updatedData;
    if (_updatedElectricity != null && _updatedElectricity!.metertype == null){
      _updatedElectricity!.metertype = 'Electricity';
    }
    print('UPDATING Electricity ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1}  ${updatedData?.description}');
    update();
  }

  void setUpdatedWater(BasicInformation? updatedData){
    _updatedWater = updatedData;
    if (_updatedWater != null && _updatedWater!.metertype == null){
      _updatedWater!.metertype = 'Water';
    }
    print('UPDATING Water ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1}  ${updatedData?.description}');
    update();
  }

  void setUpdatedGas(BasicInformation? updatedData){
    _updatedGas = updatedData;
    if (_updatedGas != null && _updatedGas!.metertype == null){
      _updatedGas!.metertype = 'Gas';
    }
    print('UPDATING Gas ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1}  ${updatedData?.description}');
    update();
  }

  void setUpdatedLetterBox(BasicInformation? updatedData){
    _updatedLetterBox = updatedData;
    if (_updatedLetterBox != null && _updatedLetterBox!.metertype == null){
      _updatedGas!.metertype = 'LetterBox';
    }
    print('UPDATING Gas ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1}  ${updatedData?.description}');
    update();
  }

  void setUpdatedGarage(BasicInformation? updatedData){
    _updatedGarage = updatedData;
    if (_updatedGarage != null && _updatedGarage!.metertype == null){
      _updatedGarage!.metertype = 'Garage';
    }
    print('UPDATING Gas ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1}  ${updatedData?.description}');
    update();
  }

  Map<String,dynamic> finalUpdate(){
    return {};
  }


  // fatchToLocalStorage(String id){
  //   final LocalStorage storage = LocalStorage("$id.json");
  //   storage.getItem(id, {
  //     'basicinformation' : [
  //     _updatedFascade?.fromJson()??{},
  //     _updatedKeys?.fromJson()??{},
  //     _updatedElectricity?.fromJson()??{},
  //     _updatedWater?.fromJson()??{},
  //     _updatedGas?.fromJson()??{},
  //     _updatedLetterBox?.fromJson()??{},
  //     _updatedGarage?.fromJson()??{},
  //   ]});
  // }
  fatchToLocalStorage(String id) async {
    final LocalStorage storage = LocalStorage('$id.json');
    await storage.ready; // Wait for storage to be ready

    var storedData = storage.getItem(id);
    if (storedData != null && storedData['basicinformation'] != null) {
      // Retrieve data for each category and set it in your controller
      var basicInformation = storedData['basicinformation'];
      setUpdatedFascade(BasicInformation.fromJson(basicInformation[0]));
      setUpdatedKeys(BasicInformation.fromJson(basicInformation[1]));
      setUpdatedElectricity(BasicInformation.fromJson(basicInformation[2]));
      setUpdatedWater(BasicInformation.fromJson(basicInformation[3]));
      setUpdatedGas(BasicInformation.fromJson(basicInformation[4]));
      setUpdatedLetterBox(BasicInformation.fromJson(basicInformation[5]));
      setUpdatedGarage(BasicInformation.fromJson(basicInformation[6]));
    }
  }

  saveToLocalStorage(String id){
    final LocalStorage storage = LocalStorage("$id.json");
    storage.setItem(id, {'basicinformation' : [
      _updatedFascade?.toJson()??{},
      _updatedKeys?.toJson()??{},
      _updatedElectricity?.toJson()??{},
      _updatedWater?.toJson()??{},
      _updatedGas?.toJson()??{},
      _updatedLetterBox?.toJson()??{},
      _updatedGarage?.toJson()??{},
    ]});
  }

}