import 'dart:convert';

import 'package:fabioo/model/inspectionModel/dependencies.dart';

import '../../clean_architecture/core/utils/debugger.dart';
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

updateDepType() {
  Constants.myLocalDB
      .put('dependenciesType', jsonEncode(DependenciesTypes().items));
}

addDependency(String name) {
  Dependencies dependency = Dependencies();
  // dependency.name =
  //     '${items[i].cardName} ${items[i].count}';
  dependency.name = name;
  dependency.type = name;
  Constants.inspection.dependencies ??= [];
  Debug("_addDependency", dependency.toJson());
  Constants.inspection.dependencies?.add(dependency);
  Constants.myLocalDB
      .put(Constants.currentInspectionId, Constants.inspection.toJson());
}

addArea(String name, int depIndex) {
  Areas area = Areas();
  // area.name =
  //     '${items[i].cardName} ${items[i].count}';
  area.name = name;
  area.type = name;
  Constants.inspection.dependencies?[depIndex].areas ??= [];
  (Constants.inspection.dependencies?[depIndex].areas?.add(area));
  Constants.myLocalDB
      .put(Constants.currentInspectionId, Constants.inspection.toJson());
}

selectAll(
    {String type = 'dependencies',
    int depIndex = -1,
    isTemplate = false,
    Function? callback,
    Function? refreshCallback}) {
  DependenciesTypes().items.map((depItem) {
    if (depItem.inspectionId == Constants.currentInspectionId &&
        depItem.primaryName?.toLowerCase() == type.toLowerCase() &&
        (depItem.count ?? 0) == 0) {
      depIndex == -1
          ? addDependency(depItem.cardName!)
          : addArea(depItem.cardName!, depIndex);
      depItem.count = 1;
    }
  }).toList();
  updateDepType();
  callback?.call();
  refreshCallback?.call();
}

clearAll(
    {String type = 'dependencies',
    int depIndex = -1,
    isTemplate = false,
    Function? callback,
    Function? refreshCallback}) {
  DependenciesTypes().items.map((depItem) {
    if (depItem.inspectionId == Constants.currentInspectionId &&
        depItem.primaryName?.toLowerCase() == type.toLowerCase()) {
      depItem.count = 0;
    }
  }).toList();
  updateDepType();
  depIndex == -1
      ? Constants.inspection.dependencies = null
      : Constants.inspection.dependencies?[depIndex].areas = null;
  Constants.myLocalDB
      .put(Constants.currentInspectionId, Constants.inspection.toJson());
  callback?.call();
  refreshCallback?.call();
}

updateDependencyType(String depItemName, {String type = 'dependencies'}) {
  final filteredDepType = DependenciesTypes()
      .items
      .where((depItem) =>
          depItem.inspectionId == Constants.currentInspectionId &&
          depItem.cardName == depItemName &&
          depItem.primaryName?.toLowerCase() == type.toLowerCase())
      .toList();
  if (filteredDepType.isNotEmpty) {
    int index = DependenciesTypes().items.indexOf(filteredDepType.first);
    DependenciesTypes().items[index].count =
        (DependenciesTypes().items[index].count ?? 1) - 1;
    updateDepType();
  }
}
