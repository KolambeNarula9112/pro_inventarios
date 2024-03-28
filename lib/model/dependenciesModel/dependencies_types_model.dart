class DependenciesTypes {
  static final DependenciesTypes _instance = DependenciesTypes._internal();

  factory DependenciesTypes() {
    return _instance;
  }

  DependenciesTypes._internal();

  // List dependencyTypes = [];
  // List<Map<String, List<Map<String, int>>>> dependencyItems = [];
  List<DependenciesItems> items = [];
}

class DependenciesItems {
  String? inspectionId, primaryName, cardName;
  int? count;

  DependenciesItems.fromJson(Map<dynamic, dynamic> json) {
    inspectionId = json['inspectionId'];
    primaryName = json['primaryName'];
    cardName = json['cardName'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['inspectionId'] = inspectionId;
    data['primaryName'] = primaryName;
    data['cardName'] = cardName;
    data['count'] = count;
    return data;
  }
}

