import 'dart:convert';

import '../../utility/constants.dart';

class DependenciesTypes {
  static final DependenciesTypes _instance = DependenciesTypes._internal();

  factory DependenciesTypes() {
    return _instance;
  }

  DependenciesTypes._internal();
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

updateDependencyType(String depItemName, {String type = 'dependencies'}) {
  final filteredDepType = DependenciesTypes()
      .items
      .where((depItem) =>
  depItem.inspectionId == Constants.currentInspectionId &&
      depItem.cardName == depItemName &&
      depItem.primaryName?.toLowerCase() == type)
      .toList();
  if(filteredDepType.isNotEmpty) {
    int index = DependenciesTypes().items.indexOf(filteredDepType.first);
    DependenciesTypes().items[index].count = (DependenciesTypes().items[index].count ?? 1) - 1;
    Constants.myLocalDB
        .put('dependenciesType', jsonEncode(DependenciesTypes().items));
  }
}
