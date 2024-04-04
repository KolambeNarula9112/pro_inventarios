class CharacteristicsModel {
  static final CharacteristicsModel _instance = CharacteristicsModel._internal();

  factory CharacteristicsModel() {
    return _instance;
  }

  CharacteristicsModel._internal();
  List<CharacteristicsItem> characteristics = [];
}

class CharacteristicsItem {
  String? characteristicsName, inspectionId, dependencyName, areaName;
  List<Map<String, bool>> characteristicsDetails = [];

  CharacteristicsItem.fromJson(Map<dynamic, dynamic> json) {
    characteristicsName = json['characteristicsName'];
    inspectionId = json['inspectionId'];
    dependencyName = json['dependencyName'];
    areaName = json['areaName'];
    if(json['characteristicsDetails'] != null) {
      characteristicsDetails = [];
      json['characteristicsDetails'].forEach((e) => characteristicsDetails.add(e));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['characteristicsName'] = characteristicsName;
    data['inspectionId'] = inspectionId;
    data['dependencyName'] = dependencyName;
    data['areaName'] = areaName;
    data['characteristicsDetails'] = characteristicsDetails.map((e) => e).toList();
    return data;
  }

}