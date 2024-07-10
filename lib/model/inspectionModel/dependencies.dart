import 'package:uuid/uuid.dart';

class Dependencies {
  String? name;
  int? priorityOrder;
  String? description;
  List<String>? dependenciesPhotos;
  List<NonConformities>? nonConformities;
  List<Areas>? areas;

  Dependencies(
      {this.name,
      this.priorityOrder,
      this.description,
      this.dependenciesPhotos,
      this.nonConformities,
      this.areas});

  Dependencies.fromJson(Map<dynamic, dynamic> json) {
    name = json['name'];
    priorityOrder = json['priorityorder'];
    description = json['description'];
    dependenciesPhotos = json['dependencies_photos'] != null
        ? json['dependencies_photos'].cast<String>()
        : <String>[];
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['priorityorder'] = priorityOrder;
    data['description'] = description;
    data['dependencies_photos'] = dependenciesPhotos;
    if (nonConformities != null) {
      data['nonconformities'] =
          nonConformities!.map((v) => v.toJson()).toList();
    }
    if (areas != null) {
      data['areas'] = areas!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NonConformities {
  List<ConformityPhotos>? dependenciesConformitiesPhotos;
  String? description;
  String? type;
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
      dependenciesConformitiesPhotos = <ConformityPhotos>[];
      json['dependencies_conformities_photos'].forEach((v) {
        dependenciesConformitiesPhotos!.add(ConformityPhotos.fromJson(v));
      });
    } else {
      dependenciesConformitiesPhotos = <ConformityPhotos>[];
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
    data['dependencies_conformities_photos'] = dependenciesConformitiesPhotos;
    data['description'] = description;
    data['checkout'] = checkout;
    data['resolved'] = resolved;
    return data;
  }
}

class Areas {
  String? name;
  String? condition;
  String? description;
  List<String>? areasPhotos;
  List<Characteristics>? characteristics;
  List<NonConformities>? nonConformities;

  Areas(
      {this.name,
      this.condition,
      this.description,
      this.areasPhotos,
      this.characteristics,
      this.nonConformities});

  Areas.fromJson(Map<dynamic, dynamic> json) {
    name = json['name'];
    condition = json['condition'];
    description = json['description'];
    areasPhotos = json['areas_photos'] != null
        ? json['areas_photos'].cast<String>()
        : <String>[];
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['condition'] = condition;
    data['description'] = description;
    data['areas_photos'] = areasPhotos;
    if (characteristics != null) {
      data['characteristics'] =
          characteristics!.map((v) => v.toJson()).toList();
    }
    if (nonConformities != null) {
      data['nonconformities'] =
          nonConformities!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Characteristics {
  String? name;
  String? value;

  Characteristics({this.name, this.value});

  Characteristics.fromJson(Map<dynamic, dynamic> json) {
    name = json['name'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['value'] = value;
    return data;
  }
}

class ConformityPhotos {
  String? id;
  String? image;
  DateTime? dateTime;
  String? referenceImage;

  ConformityPhotos({this.id, this.image, this.dateTime, this.referenceImage});

  ConformityPhotos.fromJson(Map<dynamic, dynamic> json) {
    id = json['_id'];
    image = json['image'];
    dateTime =
        json['dateTime'] != null ? DateTime.parse(json['dateTime']) : null;
    referenceImage = json['referenceImage'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['image'] = image;
    data['dateTime'] = dateTime;
    data['referenceImage'] = referenceImage;
    return data;
  }
}
