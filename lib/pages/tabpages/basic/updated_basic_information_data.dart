import 'package:fabioo/model/inspections_model.dart';
import 'package:get/get.dart';
import 'package:localstorage/localstorage.dart';


class BasicInformationController extends GetxController{

  Basicinformation? _updatedFascade;
  Basicinformation? _updatedKeys;
  Basicinformation? _updatedElectricity;
  Basicinformation? _updatedWater;
  Basicinformation? _updatedGas;
  Basicinformation? _updatedLetterBox;
  Basicinformation? _updatedGarage;

  Basicinformation? get updatedFascade => _updatedFascade;
  Basicinformation? get updatedKeys => _updatedKeys;
  Basicinformation? get updatedElectricity => _updatedElectricity;
  Basicinformation? get updatedWater => _updatedWater;
  Basicinformation? get updatedGas => _updatedGas;
  Basicinformation? get updatedLetterBox => _updatedLetterBox;
  Basicinformation? get updatedGarage => _updatedGarage;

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

  void setUpdatedFascade(Basicinformation? updatedData){

    _updatedFascade = updatedData;
    if (_updatedFascade != null && _updatedFascade!.metertype == null){
      _updatedFascade!.metertype = 'Fascade';
    }
    print('UPDATING FASCADE ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1} ${updatedData?.description}');
  }

  void setUpdatedKeys(Basicinformation? updatedData){
    _updatedKeys = updatedData;
    update();
  }

  void setUpdatedElectricity(Basicinformation? updatedData){
    _updatedElectricity = updatedData;
    if (_updatedElectricity != null && _updatedElectricity!.metertype == null){
      _updatedElectricity!.metertype = 'Electricity';
    }
    print('UPDATING Electricity ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1}  ${updatedData?.description}');
    update();
  }

  void setUpdatedWater(Basicinformation? updatedData){
    _updatedWater = updatedData;
    if (_updatedWater != null && _updatedWater!.metertype == null){
      _updatedWater!.metertype = 'Water';
    }
    print('UPDATING Water ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1}  ${updatedData?.description}');
    update();
  }

  void setUpdatedGas(Basicinformation? updatedData){
    _updatedGas = updatedData;
    if (_updatedGas != null && _updatedGas!.metertype == null){
      _updatedGas!.metertype = 'Gas';
    }
    print('UPDATING Gas ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1}  ${updatedData?.description}');
    update();
  }

  void setUpdatedLetterBox(Basicinformation? updatedData){
    _updatedLetterBox = updatedData;
    if (_updatedLetterBox != null && _updatedLetterBox!.metertype == null){
      _updatedGas!.metertype = 'LetterBox';
    }
    print('UPDATING Gas ${updatedData?.basicPhotos?.length} ${updatedData?.metertype}. ${updatedData?.reading1}  ${updatedData?.description}');
    update();
  }

  void setUpdatedGarage(Basicinformation? updatedData){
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
      setUpdatedFascade(Basicinformation.fromJson(basicInformation[0]));
      setUpdatedKeys(Basicinformation.fromJson(basicInformation[1]));
      setUpdatedElectricity(Basicinformation.fromJson(basicInformation[2]));
      setUpdatedWater(Basicinformation.fromJson(basicInformation[3]));
      setUpdatedGas(Basicinformation.fromJson(basicInformation[4]));
      setUpdatedLetterBox(Basicinformation.fromJson(basicInformation[5]));
      setUpdatedGarage(Basicinformation.fromJson(basicInformation[6]));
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