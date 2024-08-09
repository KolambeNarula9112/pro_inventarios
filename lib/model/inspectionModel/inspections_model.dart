import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/model/photos_model.dart';
import 'package:uuid/uuid.dart';

import '../../clean_architecture/core/utils/debugger.dart';
import '../../clean_architecture/core/utils/generic_remote_datasource.dart';
import '../../clean_architecture/features/media_upload/utils/sync.dart';
import '../../utility/constants.dart';
import 'package:deepcopy/deepcopy.dart';
import 'package:http/http.dart' as http;

class InspectionModels {
  List<Inspection>? inspection;
  InspectionModels({this.inspection});

  InspectionModels.fromJson(Map<String, dynamic> json) {
    if (json['inspection'] != null) {
      inspection = <Inspection>[];
      json['inspection'].forEach((v) {
        //
        // if (v['uniqueId'] == "INV0048") {
        //   Sync.createFolderInAppDocDir(v['_id']).then((inspectionDirPath) {
        //     Debug("media_directory_path", inspectionDirPath);
        //     Map<dynamic, dynamic> inspectionData = v;
        //     //Constants.myLocalDB.put(Constants.currentInspectionId)
        //     Debug("inspection_data", inspectionData);
        //     Sync syncObj = Sync();
        //     Map<dynamic, dynamic> dataCopy = inspectionData.deepcopy();
        //     syncObj.recursiveTraverse(dataCopy, type: "downloadCreateKey");
        //     Debug("data_after_traverse_url_array", syncObj.downloadUrlDataKeys);
        //     //Debug("inspection_data_after_replace_", dataCopy);
        //     http.Client client = http.Client();
        //     final dto = GenericRemoteDatasourceImplementation(client: client);
        //     Future.wait(syncObj.downloadUrlDataKeys.map((e) async {
        //       String mediaPath =
        //           await syncObj.downloadAndSaveFileToUploadDirectory(
        //               e.values.first, v['_id']);
        //       syncObj.urlDataKeys.add({e.keys.first: mediaPath});
        //       Debug("inspection_data_after", inspectionData);
        //     }).toList())
        //         .then((value) {
        //       syncObj.recursiveTraverse(dataCopy, type: "replaceUrl");
        //       Debug("inspection_data_after_replace_9", dataCopy);
        //     });
        //
        //     //     .then((value) {
        //     //   syncObj.recursiveTraverse(dataCopy, type: "replaceUrl");
        //     //   Debug("inspection_data_after_replace", inspectionData);
        //     // });
        //   });
        // }
        //

        inspection!.add(Inspection.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (inspection != null) {
      data['inspection'] = inspection!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Inspection {
  String? id;
  Surveyor? surveyor;
  AccessInformation? accessInformation;
  Accompanyinspection? accompanyInspection;
  String? sId;
  String? type;
  String? approvalStatus;
  String? uniqueId;
  bool? isDelete;
  String? status;
  List<People>? people;
  String? entityId, dependencyDescription;
  List<BasicInformation>? basicInformation;
  List<PhotosModel>? dependencyPhotos;
  List<Dependencies>? dependencies;
  SummaryTab? summaryTab;
  String? createdAt;
  String? updatedAt;
  int? iV;
  List<String>? attachment;
  String? comment;
  PropertyId? propertyId;

  Inspection(
      {this.surveyor,
      this.accessInformation,
      this.accompanyInspection,
      this.sId,
      this.type,
      this.approvalStatus,
      this.uniqueId,
      this.isDelete,
      this.status,
      this.people,
      this.dependencyDescription,
      this.dependencyPhotos,
      this.dependencies,
      this.entityId,
      this.basicInformation,
      this.summaryTab,
      this.createdAt,
      this.updatedAt,
      this.iV,
      this.attachment,
      this.comment,
      this.propertyId})
      : id = const Uuid().v1();

  factory Inspection.fromJson(Map<dynamic, dynamic> json) {
    return Inspection(
      surveyor:
          json['surveyor'] != null ? Surveyor.fromJson(json['surveyor']) : null,
      accessInformation: json['accessinformation'] != null
          ? AccessInformation.fromJson(json['accessinformation'])
          : null,
      accompanyInspection: json['accompanyinspection'] != null
          ? Accompanyinspection.fromJson(json['accompanyinspection'])
          : null,
      sId: json['_id'] ?? 'null',
      type: json['type'] ?? 'null',
      approvalStatus: json['approvalstatus'],
      uniqueId: json['uniqueId'] ?? 'null',
      isDelete: json['isdelete'],
      status: json['status'] ?? 'null',
      people: json['people'] != null
          ? List<People>.from(json['people'].map((x) => People.fromJson(x)))
          : null,
      entityId: json['entityId'],
      basicInformation: json['basicinformation'] != null
          ? List<BasicInformation>.from((json['basicinformation'] as List)
              .map((x) => BasicInformation.fromJson(x)))
          : <BasicInformation>[],
      dependencyDescription: json['dependencydescription'],
      dependencyPhotos: json['dependencyphotos'] != null
          ? List<PhotosModel>.from((json['dependencyphotos'] as List)
              .map((x) => PhotosModel.fromJson(x)))
          : <PhotosModel>[],
      // dependencyPhotos: json['dependencyphotos'] != null
      //     ? List<String>.from(json['dependencyphotos'].map((x) => x.toString()))
      //     : [],
      dependencies: json['dependencies'] != null
          ? List<Dependencies>.from(
              json['dependencies'].map((e) => Dependencies.fromJson(e)))
          : <Dependencies>[],
      summaryTab:
          json['summary'] != null ? SummaryTab.fromJson(json['summary']) : null,
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      iV: json['__v'],
      attachment: json['attachment'] == null
          ? json['attachment']
          : (json['attachment'] as List).isEmpty
              ? null
              : (json['attachment'] as List).map((e) => e.toString()).toList(),
      comment: json['comment'],
      propertyId: PropertyId.fromJson(json['propertyId'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['surveyor'] = surveyor?.toJson();
    if (accessInformation != null) {
      data['accessinformation'] = accessInformation!.toJson();
    }
    if (accompanyInspection != null) {
      data['accompanyinspection'] = accompanyInspection!.toJson();
    }
    data['_id'] = sId;
    data['type'] = type;
    data['approvalstatus'] = approvalStatus;
    data['uniqueId'] = uniqueId;
    data['isdelete'] = isDelete;
    data['status'] = status;
    if (people != null) {
      data['people'] = people!.map((v) => v.toJson()).toList();
    }
    data['entityId'] = entityId;
    data['basicinformation'] =
        basicInformation?.map((v) => v.toJson()).toList();
    data['dependencydescription'] = dependencyDescription;
    if (dependencyPhotos != null) {
      data['dependencyphotos'] =
          dependencyPhotos!.map((v) => v.toJson()).toList();
    }
    data['dependencies'] = dependencies?.map((e) => e.toJson()).toList();
    data['summary'] = summaryTab?.toJson();
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['attachment'] = attachment;
    data['comment'] = comment;
    data['propertyId'] = propertyId?.toJson();
    return data;
  }
}

class Surveyor {
  String? id;
  UserId? userId;
  String? surveyorDate;
  String? surveyorComments;

  Surveyor({this.userId, this.surveyorDate, this.surveyorComments})
      : id = const Uuid().v1();

  Surveyor.fromJson(Map<dynamic, dynamic> json) {
    userId = json['userId'] != null ? UserId.fromJson(json['userId']) : null;
    surveyorDate = json['surveyordate'];
    surveyorComments = json['surveyorcomments'];
    id = const Uuid().v1();
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (userId != null) {
      data['userId'] = userId!.toJson();
    }
    data['surveyordate'] = surveyorDate;
    data['surveyorcomments'] = surveyorComments;
    return data;
  }
}

class SummaryTab {
  String? id;
  String? bedroom;
  String? livingroom;
  String? bathroom;
  String? suite;
  String? terrace;
  String? veranda;

  SummaryTab({
    this.bedroom,
    this.livingroom,
    this.bathroom,
    this.suite,
    this.terrace,
    this.veranda,
  }) : id = const Uuid().v1();

  factory SummaryTab.fromJson(Map<dynamic, dynamic> json) {
    return SummaryTab(
      bedroom: json['bedroom'],
      livingroom: json['livingroom'],
      bathroom: json['bathroom'],
      suite: json['suite'],
      terrace: json['terrace'],
      veranda: json['veranda'],
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['bedroom'] = bedroom;
    data['livingroom'] = livingroom;
    data['bathroom'] = bathroom;
    data['suite'] = suite;
    data['terrace'] = terrace;
    data['veranda'] = veranda;
    return data;
  }
}

class UserId {
  String? id;
  String? name;
  String? email;

  UserId({this.id, this.name, this.email});

  UserId.fromJson(Map<dynamic, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['email'] = email;
    return data;
  }
}

class AccessInformation {
  Removalkeysother? removalkeysother;
  Returnkeysother? returnkeysother;
  String? removalkeys;
  String? returnkeys;
  String? comment1;

  AccessInformation(
      {this.removalkeysother,
      this.returnkeysother,
      this.removalkeys,
      this.returnkeys,
      this.comment1});

  AccessInformation.fromJson(Map<dynamic, dynamic> json) {
    removalkeysother = json['removalkeysother'] != null
        ? Removalkeysother.fromJson(json['removalkeysother'])
        : null;
    returnkeysother = json['returnkeysother'] != null
        ? Returnkeysother.fromJson(json['returnkeysother'])
        : null;
    removalkeys = json['removalkeys'];
    returnkeys = json['returnkeys'];
    comment1 = json['comment1'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (removalkeysother != null) {
      data['removalkeysother'] = removalkeysother!.toJson();
    }
    if (returnkeysother != null) {
      data['returnkeysother'] = returnkeysother!.toJson();
    }
    data['removalkeys'] = removalkeys;
    data['returnkeys'] = returnkeys;
    data['comment1'] = comment1;
    return data;
  }
}

class Removalkeysother {
  String? houseno1;
  String? street1;
  String? pincode1;
  String? city1;
  String? state1;

  Removalkeysother(
      {this.houseno1, this.street1, this.pincode1, this.city1, this.state1});

  Removalkeysother.fromJson(Map<dynamic, dynamic> json) {
    houseno1 = json['houseno1'];
    street1 = json['street1'];
    pincode1 = json['pincode1'];
    city1 = json['city1'];
    state1 = json['state1'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['houseno1'] = houseno1;
    data['street1'] = street1;
    data['pincode1'] = pincode1;
    data['city1'] = city1;
    data['state1'] = state1;
    return data;
  }
}

class Returnkeysother {
  String? houseno2;
  String? street2;
  String? pincode2;
  String? city2;
  String? state2;

  Returnkeysother(
      {this.houseno2, this.street2, this.pincode2, this.city2, this.state2});

  Returnkeysother.fromJson(Map<dynamic, dynamic> json) {
    houseno2 = json['houseno2'];
    street2 = json['street2'];
    pincode2 = json['pincode2'];
    city2 = json['city2'];
    state2 = json['state2'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['houseno2'] = houseno2;
    data['street2'] = street2;
    data['pincode2'] = pincode2;
    data['city2'] = city2;
    data['state2'] = state2;
    return data;
  }
}

class Accompanyinspection {
  String? going;
  String? name;
  String? date;
  String? contact;
  String? time;
  String? email1;
  String? comment2;

  Accompanyinspection(
      {this.going,
      this.name,
      this.date,
      this.contact,
      this.time,
      this.email1,
      this.comment2});

  Accompanyinspection.fromJson(Map<dynamic, dynamic> json) {
    going = json['going'];
    name = json['name'];
    date = json['date'];
    contact = json['contact'];
    time = json['time'];
    email1 = json['email1'];
    comment2 = json['comment2'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['going'] = going;
    data['name'] = name;
    data['date'] = date;
    data['contact'] = contact;
    data['time'] = time;
    data['email1'] = email1;
    data['comment2'] = comment2;
    return data;
  }
}

class People {
  ClientId? clientId;
  String? role;
  bool? addToReport;
  String? sId;

  People({this.clientId, this.role, this.addToReport, this.sId});

  People.fromJson(Map<dynamic, dynamic> json) {
    clientId =
        json['clientId'] != null ? ClientId.fromJson(json['clientId']) : null;
    role = json['role'];
    addToReport = json['addToReport'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (clientId != null) {
      data['clientId'] = clientId!.toJson();
    }
    data['role'] = role;
    data['addToReport'] = addToReport;
    data['_id'] = sId;
    return data;
  }
}

class ClientId {
  String? id;
  String? name;
  String? cpf;

  ClientId({this.id, this.name, this.cpf});

  ClientId.fromJson(Map<dynamic, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    cpf = json['cpf'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['cpf'] = cpf;
    return data;
  }
}

class BasicInformation {
  String? metertype;
  String? reading1;
  String? reading2;
  bool? noTableToAccess;
  String? description;
  List<PhotosModel>? basicPhotos;
  String? sId;

  BasicInformation(
      {this.metertype,
      this.reading1,
      this.reading2,
      this.noTableToAccess,
      this.description,
      this.basicPhotos,
      this.sId});

  BasicInformation.fromJson(Map<dynamic, dynamic> json) {
    metertype = json['metertype'];
    reading1 = json['reading1'];
    reading2 = json['reading2'];
    noTableToAccess = json['notabletoaccess'];
    description = json['description'];
    // basicPhotos = json['basic_photos'].cast<String>();
    // basicPhotos = json['basic_photos'] != null
    //     ? List<String>.from(json['basic_photos'].map((x) => x.toString()))
    //     : null;
    basicPhotos = json['basic_photos'] != null
        ? List<PhotosModel>.from(
            (json['basic_photos'] as List).map((x) => PhotosModel.fromJson(x)))
        : <PhotosModel>[];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['metertype'] = metertype;
    data['reading1'] = reading1;
    data['reading2'] = reading2;
    data['notabletoaccess'] = noTableToAccess;
    data['description'] = description;
    if (basicPhotos != null) {
      data['basic_photos'] = basicPhotos!.map((e) => e.toJson()).toList();
    }
    data['_id'] = sId;
    return data;
  }

  BasicInformation copyWith({
    String? metertype,
    String? reading1,
    String? reading2,
    bool? noTableToAccess,
    String? description,
    List<PhotosModel>? basicPhotos,
    String? sId,
  }) {
    return BasicInformation(
      metertype: metertype ?? this.metertype,
      reading1: reading1 ?? this.reading1,
      reading2: reading2 ?? this.reading2,
      noTableToAccess: noTableToAccess ?? this.noTableToAccess,
      description: description ?? this.description,
      basicPhotos: basicPhotos ?? this.basicPhotos,
      sId: sId ?? this.sId,
    );
  }
}

class PropertyId {
  final String sId;
  final String uniqueId;
  //final Type type;
  final String type;
  //final Purpose purpose;
  final String purpose;
  String? area;
  String? furnished;
  int? rooms;
  String? pincode;
  String? city;
  String? street;
  String? state;
  String? neighborhood;
  String? complement;
  String? roadno;
  String? entityId;
  String? createdAt;

  PropertyId({
    required this.sId,
    required this.uniqueId,
    required this.type,
    required this.purpose,
    this.area,
    this.furnished,
    this.rooms,
    this.pincode,
    this.city,
    this.street,
    this.state,
    this.neighborhood,
    this.complement,
    this.roadno,
    this.entityId,
    this.createdAt,
  });

  factory PropertyId.fromJson(Map<dynamic, dynamic> json) {
    return PropertyId(
      sId: json['_id'] ?? 'null',
      uniqueId: json['uniqueId'] ?? 'null',
      //type: Type.fromJson(json['type'] ?? {}),
      type: json['type'] == null || json['type'].runtimeType != String
          ? 'null'
          : json['type'],
      //purpose: Purpose.fromJson(json['purpose'] ?? {}),
      purpose: json['purpose'] == null || json['purpose'].runtimeType != String
          ? 'null'
          : json['purpose'],
      area: json['area'],
      furnished: json['furnished'],
      rooms: json['rooms'],
      pincode: json['pincode'], // area code
      city: json['city'],
      street: json['street'],
      state: json['state'],
      neighborhood: json['neighborhood'],
      complement: json['complement'],
      roadno: json['roadno'], // street no.
      entityId: json['entityId'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = sId;
    data['uniqueId'] = uniqueId;
    //data['type'] = type.toJson();
    data['type'] = type;
    //data['purpose'] = purpose.toJson();
    data['purpose'] = purpose;
    data['area'] = area;
    data['furnished'] = furnished;
    data['rooms'] = rooms;
    data['pincode'] = pincode;
    data['city'] = city;
    data['street'] = street;
    data['state'] = state;
    data['neighborhood'] = neighborhood;
    data['complement'] = complement;
    data['roadno'] = roadno;
    data['entityId'] = entityId;
    data['createdAt'] = createdAt;
    return data;
  }
}

class Type {
  String? id;
  String? name;
  String? status;

  Type({this.id, this.name, this.status});

  Type.fromJson(Map<dynamic, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['status'] = status;
    return data;
  }
}

class Purpose {
  String? id;
  String? name;
  String? status;

  Purpose({this.id, this.name, this.status});

  Purpose.fromJson(Map<dynamic, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['status'] = status;
    return data;
  }
}
