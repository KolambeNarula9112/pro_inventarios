import 'package:fabioo/model/photos_model.dart';
import 'package:uuid/uuid.dart';

class Dependencies {
  String? id;
  String? name;
  String? type;
  int? priorityOrder;
  String? description;
  List<PhotosModel>? dependenciesPhotos;
  List<NonConformities>? nonConformities;
  List<Areas>? areas;
  bool? isCustom;

  Dependencies(
      {this.name,
      this.type,
      this.priorityOrder,
      this.description,
      this.dependenciesPhotos,
      this.nonConformities,
      this.areas,
      this.isCustom = false})
      : id = const Uuid().v1();

  Dependencies.fromJson(Map<dynamic, dynamic> json) {
    name = json['name'];
    if (json['type'] != null) type = json['type'];
    priorityOrder = json['priorityorder'];
    description = json['description'];
    if (json['id'] != null) id = json['id'];
    // dependenciesPhotos = json['dependencies_photos'] != null
    //     ? json['dependencies_photos'].cast<String>()
    //     : <String>[];

    if (json['dependencies_photos'] != null) {
      dependenciesPhotos = <PhotosModel>[];
      json['dependencies_photos'].forEach((v) {
        dependenciesPhotos!.add(PhotosModel.fromJson(v));
      });
    } else {
      dependenciesPhotos = <PhotosModel>[];
    }

    if (json['nonconformities'] != null) {
      nonConformities = <NonConformities>[];
      json['nonconformities'].forEach((v) {
        nonConformities!.add(NonConformities.fromJson(v));
      });
    } else {
      nonConformities = <NonConformities>[];
    }
    if (json['areas'] != null) {
      areas = <Areas>[];
      json['areas'].forEach((v) {
        areas!.add(Areas.fromJson(v));
      });
    } else {
      areas = <Areas>[];
    }
    if (json['isCustom'] != null) {
      isCustom = json['isCustom'];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (id != null) data['id'] = id;
    data['name'] = name;
    if (type != null) data['type'] = type;
    data['priorityorder'] = priorityOrder;
    data['description'] = description;
    //data['dependencies_photos'] = dependenciesPhotos;
    if (dependenciesPhotos != null) {
      data['dependencies_photos'] =
          dependenciesPhotos!.map((v) => v.toJson()).toList();
    }
    if (nonConformities != null) {
      data['nonconformities'] =
          nonConformities!.map((v) => v.toJson()).toList();
    }
    if (areas != null) {
      data['areas'] = areas!.map((v) => v.toJson()).toList();
    }
    data['isCustom'] = isCustom;
    return data;
  }
}

class NonConformities {
  List<PhotosModel>? dependenciesConformitiesPhotos;
  String? description;
  String? type; // "Owner Responsible" "Renter Responsible" "Same Condition"
  int? cost;
  bool? resolved;
  bool? checkout;
  String? id;

  NonConformities(
      {this.dependenciesConformitiesPhotos,
      this.description,
      this.type,
      this.cost,
      this.resolved,
      this.checkout})
      : id = const Uuid().v1();

  NonConformities.fromJson(Map<dynamic, dynamic> json) {
    // if (json['dependencies_conformities_photos'] != null) {
    //   dependenciesConformitiesPhotos =
    //       json['dependencies_conformities_photos'].cast<String>();
    // }
    if (json['dependencies_conformities_photos'] != null) {
      dependenciesConformitiesPhotos = <PhotosModel>[];
      json['dependencies_conformities_photos'].forEach((v) {
        dependenciesConformitiesPhotos!.add(PhotosModel.fromJson(v));
      });
    } else {
      dependenciesConformitiesPhotos = <PhotosModel>[];
    }
    description = json['description'];
    type = json['type'];
    cost = json['cost'];
    resolved = json['resolved'];
    checkout = json['checkout'];
    id = const Uuid().v1();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (dependenciesConformitiesPhotos != null) {
      data['dependencies_conformities_photos'] =
          dependenciesConformitiesPhotos!.map((v) => v.toJson()).toList();
    }
    data['description'] = description;
    data['checkout'] = checkout;
    data['resolved'] = resolved;
    return data;
  }
}

class Areas {
  String? id;
  String? name;
  String? type;
  String? condition;
  String? description;
  bool? isCustom;
  List<PhotosModel>? areasPhotos;
  List<Characteristics>? characteristics;
  List<NonConformities>? nonConformities;

  Areas(
      {this.name,
        this.type,
      this.condition,
      this.description,
      this.areasPhotos,
      this.characteristics,
      this.nonConformities,
      this.isCustom = false})
      : id = const Uuid().v1();

  Areas.fromJson(Map<dynamic, dynamic> json) {
    id = const Uuid().v1();
    name = json['name'];
    if (json['type'] != null) type = json['type'];
    condition = json['condition'];
    description = json['description'];
    // areasPhotos = json['areas_photos'] != null
    //     ? json['areas_photos'].cast<String>()
    //     : <String>[];
    if (json['areas_photos'] != null) {
      areasPhotos = <PhotosModel>[];
      json['areas_photos'].forEach((v) {
        areasPhotos!.add(PhotosModel.fromJson(v));
      });
    } else {
      areasPhotos = <PhotosModel>[];
    }
    if (json['characteristics'] != null) {
      characteristics = <Characteristics>[];
      json['characteristics'].forEach((v) {
        characteristics!.add(Characteristics.fromJson(v));
      });
    }
    if (json['nonconformities'] != null) {
      nonConformities = <NonConformities>[];
      json['nonconformities'].forEach((v) {
        nonConformities!.add(NonConformities.fromJson(v));
      });
    }
    if (json['isCustom'] != null) {
      isCustom = json['isCustom'];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    if (type != null) data['type'] = type;
    data['condition'] = condition;
    data['description'] = description;
    // data['areas_photos'] = areasPhotos;
    if (areasPhotos != null) {
      data['areas_photos'] = areasPhotos!.map((v) => v.toJson()).toList();
    }
    if (characteristics != null) {
      data['characteristics'] =
          characteristics!.map((v) => v.toJson()).toList();
    }
    if (nonConformities != null) {
      data['nonconformities'] =
          nonConformities!.map((v) => v.toJson()).toList();
    }
    data['isCustom'] = isCustom;
    return data;
  }
}

class Characteristics {
  String? id;
  String? name;
  String? value;
  int? charMasterIndex;
  bool? isCustom;
  bool? isCommon;

  //true - custom , false - master

  Characteristics(
      {this.name,
      this.value,
      this.charMasterIndex,
      this.isCustom = false,
      this.isCommon})
      : id = const Uuid().v1();

  Characteristics.fromJson(Map<dynamic, dynamic> json) {
    id = const Uuid().v1();
    name = json['name'];
    value = json['value'];
    if (json['value'] != null) {
      charMasterIndex = json['charMasterIndex'];
    }
    if (json['isCommon'] != null) {
      isCommon = json['isCommon'];
    }
    if (json['isCustom'] != null) {
      isCustom = json['isCustom'];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['value'] = value;
    if (charMasterIndex != null) {
      data['charMasterIndex'] = charMasterIndex;
    }
    data['isCommon'] = isCommon;
    data['isCustom'] = isCustom;
    return data;
  }
}
