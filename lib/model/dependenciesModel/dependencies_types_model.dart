import 'dart:convert';

import 'package:fabioo/model/inspectionModel/dependencies.dart';

import '../../clean_architecture/core/utils/debugger.dart';
import '../../clean_architecture/features/area_master/domain/entity/area_master.dart';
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
  String? inspectionId, primaryName, cardName, parentId;
  int? count;

  DependenciesItems.fromJson(Map<dynamic, dynamic> json) {
    inspectionId = json['inspectionId'];
    primaryName = json['primaryName'];
    cardName = json['cardName'];
    parentId = json['parentId'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['inspectionId'] = inspectionId;
    data['primaryName'] = primaryName;
    data['cardName'] = cardName;
    data['parentId'] = parentId;
    data['count'] = count;
    return data;
  }
}

updateDepType() {
  Constants.myLocalDB
      .put('dependenciesType', jsonEncode(DependenciesTypes().items));
}

updateDepTypeTemplate() {
  Constants.myLocalDB
      .put('dependenciesTypeTemplate', jsonEncode(DependenciesTypes().items));
}

addMasterArea(String depName, String parentId, List<AreaMaster> areaMaster,
    {String type = "template"}) {
  areaMaster.map((e) {
    Debug(e.name, parentId);
    DependenciesTypes().items.add(DependenciesItems.fromJson({
          "cardName": e.name,
          "primaryName": depName,
          "parentId": parentId,
          "inspectionId": type == 'template'
              ? Constants.currentTemplateId
              : Constants.currentInspectionId,
          "count": 0
        }));
  }).toList();
}

addDependency(String name, {bool isTemplate = false, Function? callback}) {
  Dependencies dependency = Dependencies();
  // dependency.name =
  //     '${items[i].cardName} ${items[i].count}';
  dependency.name = name;
  dependency.type = name;

  Debug("_addDependency", dependency.toJson());
  if (isTemplate) {
    Constants.template.dependencies ??= [];
    Constants.template.dependencies?.add(dependency);
    Constants.myLocalDB
        .put(Constants.currentTemplateId, Constants.template.toJson());
  } else {
    Constants.inspection.dependencies ??= [];
    Constants.inspection.dependencies?.add(dependency);
    Constants.myLocalDB
        .put(Constants.currentInspectionId, Constants.inspection.toJson());
  }
  callback?.call(dependency.id);
}

addArea(String name, int depIndex, {bool isTemplate = false}) {
  Areas area = Areas();
  // area.name =
  //     '${items[i].cardName} ${items[i].count}';
  area.name = name;
  area.type = name;
  if (isTemplate) {
    Constants.template.dependencies?[depIndex].areas ??= [];
    (Constants.template.dependencies?[depIndex].areas?.add(area));
    Constants.myLocalDB
        .put(Constants.currentTemplateId, Constants.template.toJson());
  } else {
    Constants.inspection.dependencies?[depIndex].areas ??= [];
    (Constants.inspection.dependencies?[depIndex].areas?.add(area));
    Constants.myLocalDB
        .put(Constants.currentInspectionId, Constants.inspection.toJson());
  }
}

selectAll(
    {String type = 'dependencies',
    int depIndex = -1,
    isTemplate = false,
    Function? callback,
    Function? refreshCallback}) {
  final inspectionId =
      isTemplate ? Constants.currentTemplateId : Constants.currentInspectionId;
  DependenciesTypes().items.map((depItem) {
    if (depItem.inspectionId == inspectionId &&
        depItem.primaryName?.toLowerCase() == type.toLowerCase() &&
        (depItem.count ?? 0) == 0) {
      depIndex == -1
          ? addDependency(depItem.cardName!, isTemplate: isTemplate)
          : addArea(depItem.cardName!, depIndex, isTemplate: isTemplate);
      depItem.count = 1;
    }
  }).toList();
  isTemplate ? updateDepTypeTemplate() : updateDepType();
  callback?.call();
  refreshCallback?.call();
}

clearAll(
    {String type = 'dependencies',
    int depIndex = -1,
    isTemplate = false,
    Function? callback,
    Function? refreshCallback}) {
  final inspectionId =
      isTemplate ? Constants.currentTemplateId : Constants.currentInspectionId;
  DependenciesTypes().items.map((depItem) {
    if (depItem.inspectionId == inspectionId &&
        depItem.primaryName?.toLowerCase() == type.toLowerCase()) {
      depItem.count = 0;
    }
  }).toList();
  isTemplate ? updateDepTypeTemplate() : updateDepType();
  if (isTemplate) {
    depIndex == -1
        ? Constants.template.dependencies = null
        : Constants.template.dependencies?[depIndex].areas = null;
    Constants.myLocalDB
        .put(Constants.currentTemplateId, Constants.template.toJson());
  } else {
    depIndex == -1
        ? Constants.inspection.dependencies = null
        : Constants.inspection.dependencies?[depIndex].areas = null;
    Constants.myLocalDB
        .put(Constants.currentInspectionId, Constants.inspection.toJson());
  }

  callback?.call();
  refreshCallback?.call();
}

updateDependencyType(String depItemName,
    {String type = 'dependencies', isRemove = true, isTemplate = false}) {
  String inspectionId =
      isTemplate ? Constants.currentTemplateId : Constants.currentInspectionId;
  final filteredDepType = DependenciesTypes()
      .items
      .where((depItem) =>
          depItem.inspectionId == inspectionId &&
          depItem.cardName == depItemName &&
          depItem.primaryName?.toLowerCase() == type.toLowerCase())
      .toList();
  filteredDepType.map((e)=> Debug(
    "_updateDependencyType3",e.toJson() )).toList();

  if (filteredDepType.isNotEmpty) {
    int index = DependenciesTypes().items.indexOf(filteredDepType.first);
    final value = isRemove ? -1 : 1;
    DependenciesTypes().items[index].count =
        (DependenciesTypes().items[index].count ?? 1) + value;
    isTemplate ? updateDepTypeTemplate() : updateDepType();
  }
}
