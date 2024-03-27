class InspectionModels {

  List<Inspection>? inspection;
  InspectionModels({this.inspection});

  InspectionModels.fromJson(Map<String, dynamic> json) {
    if (json['inspection'] != null) {
      inspection = <Inspection>[];
      json['inspection'].forEach((v) {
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
  final Surveyor surveyor;
  final SummaryTab summary;
  Accessinformation? accessinformation;
  Accompanyinspection? accompanyinspection;
  final String sId;
  final String type;
  String? approvalstatus;
  final String uniqueId;
  bool? isdelete;
  final String status;
  List<People>? people;
  String? entityId;
  List<Basicinformation> basicinformation = [];
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? attachment;
  String? comment;
  final PropertyId propertyId;

  Inspection(
      {
        required this.surveyor,
        required this.summary,
        this.accessinformation,
        this.accompanyinspection,
        required this.sId,
        required this.type,
        this.approvalstatus,
        required this.uniqueId,
        this.isdelete,
        required this.status,
        this.people,
        this.entityId,
        required this.basicinformation,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.attachment,
        this.comment,
        required this.propertyId
      });

  factory Inspection.fromJson(Map<String, dynamic> json) {
    return Inspection(
      surveyor: Surveyor.fromJson(json['surveyor'] ?? {}),
      summary: SummaryTab.fromJson(json['summary'] ?? {}),
      accessinformation: json['accessinformation'] != null ? Accessinformation.fromJson(json['accessinformation']) : null,
      accompanyinspection: json['accompanyinspection'] != null ? Accompanyinspection.fromJson(json['accompanyinspection']) : null,
      sId: json['_id'] ?? 'null',
      type: json['type'] ?? 'null',
      approvalstatus: json['approvalstatus'],
      uniqueId: json['uniqueId'] ?? 'null',
      isdelete: json['isdelete'],
      status: json['status'] ?? 'null',
      people: json['people'] != null ? List<People>.from(json['people'].map((x) => People.fromJson(x))) : null,
      entityId: json['entityId'],
      basicinformation: json['basicinformation'] != null ? List<Basicinformation>.from(json['basicinformation'].map((x) => Basicinformation.fromJson(x))) : [],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      iV: json['__v'],
      attachment: json['attachment'],
      comment: json['comment'],
      propertyId: PropertyId.fromJson(json['propertyId'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['surveyor'] = surveyor.toJson();
    data['summary'] = summary.toJson();
      if (accessinformation != null) {
      data['accessinformation'] = accessinformation!.toJson();
    }
    if (accompanyinspection != null) {
      data['accompanyinspection'] = accompanyinspection!.toJson();
    }
    data['_id'] = sId;
    data['type'] = type;
    data['approvalstatus'] = approvalstatus;
    data['uniqueId'] = uniqueId;
    data['isdelete'] = isdelete;
    data['status'] = status;
    if (people != null) {
      data['people'] = people!.map((v) => v.toJson()).toList();
    }
    data['entityId'] = entityId;
    data['basicinformation'] =
        basicinformation.map((v) => v.toJson()).toList();
      data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['attachment'] = attachment;
    data['comment'] = comment;
    data['propertyId'] = propertyId.toJson();
      return data;
  }
}

class Surveyor {
  UserId? userId;
  String? surveyordate;
  String? surveyorcomments;

  Surveyor({this.userId, this.surveyordate, this.surveyorcomments});

  Surveyor.fromJson(Map<String, dynamic> json) {
    userId = json['userId'] != null
        ? UserId.fromJson(json['userId'])
        : null;
    surveyordate = json['surveyordate'];
    surveyorcomments = json['surveyorcomments'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    if (userId != null) {
      data['userId'] = userId!.toJson();
    }
    data['surveyordate'] = surveyordate;
    data['surveyorcomments'] = surveyorcomments;
    return data;
  }
}
class SummaryTab {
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
  });

  factory SummaryTab.fromJson(Map<String, dynamic> json) {
    return SummaryTab(
      bedroom: json['bedroom'] ?? 'null',
      livingroom: json['livingroom'] ?? 'null',
      bathroom: json['bathroom'] ?? 'null',
      suite: json['suite'] ?? 'null',
      terrace: json['terrace'] ?? 'null',
      veranda: json['veranda'] ?? 'null',
    );
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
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

  UserId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['email'] = email;
    return data;
  }
}

class Accessinformation {
  Removalkeysother? removalkeysother;
  Returnkeysother? returnkeysother;
  String? removalkeys;
  String? returnkeys;
  String? comment1;

  Accessinformation(
      {
        this.removalkeysother,
        this.returnkeysother,
        this.removalkeys,
        this.returnkeys,
        this.comment1
      });

  Accessinformation.fromJson(Map<String, dynamic> json) {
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
    final  data = <String, dynamic>{};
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

  Removalkeysother.fromJson(Map<String, dynamic> json) {
    houseno1 = json['houseno1'];
    street1 = json['street1'];
    pincode1 = json['pincode1'];
    city1 = json['city1'];
    state1 = json['state1'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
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

  Returnkeysother.fromJson(Map<String, dynamic> json) {
    houseno2 = json['houseno2'];
    street2 = json['street2'];
    pincode2 = json['pincode2'];
    city2 = json['city2'];
    state2 = json['state2'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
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
  int? contact;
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

  Accompanyinspection.fromJson(Map<String, dynamic> json) {
    going = json['going'];
    name = json['name'];
    date = json['date'];
    contact = json['contact'];
    time = json['time'];
    email1 = json['email1'];
    comment2 = json['comment2'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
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

  People.fromJson(Map<String, dynamic> json) {
    clientId = json['clientId'] != null
        ? ClientId.fromJson(json['clientId'])
        : null;
    role = json['role'];
    addToReport = json['addToReport'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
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

  ClientId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    cpf = json['cpf'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['cpf'] = cpf;
    return data;
  }
}

class Basicinformation {
  String? metertype;
  String? reading1;
  String? reading2;
  String? noTableToAccess;
  String? description;
  List<String>? basicPhotos;
  String? sId;

  Basicinformation({this.metertype, this.reading1,this.reading2,this.noTableToAccess,this.description, this.basicPhotos, this.sId});

  Basicinformation.fromJson(Map<String, dynamic> json) {
    metertype = json['metertype'];
    reading1 = json['reading1'];
    reading2 = json['reading2'];
    noTableToAccess = json['notabletoaccess'];
    description = json['description'];
    // basicPhotos = json['basic_photos'].cast<String>();
    basicPhotos = json['basic_photos'] != null
        ? List<String>.from(json['basic_photos'].map((x) => x.toString()))
        : null;
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['metertype'] = metertype;
    data['reading1'] = reading1;
    data['reading2'] = reading2;
    data['notabletoaccess'] = noTableToAccess;
    data['description'] = description;
    data['basic_photos'] = basicPhotos;
    data['_id'] = sId;
    return data;
  }

  Basicinformation copyWith({
    String? metertype,
    String? reading1,
    String? reading2,
    String? noTableToAccess,
    String? description,
    List<String>? basicPhotos,
    String? sId,
  }){
    return Basicinformation(
      metertype : metertype??this.metertype,
      reading1 : reading1??this.reading1,
      reading2 : reading2??this.reading2,
      noTableToAccess : noTableToAccess??this.noTableToAccess,
      description : description??this.description,
      basicPhotos : basicPhotos??this.basicPhotos,
      sId : sId??this.sId,
    );
  }
}

class PropertyId {
  final String sId;
  final String uniqueId;
  final Type type;
  final Purpose purpose;
  String? area;
  String? furnished;
  int? rooms;
  int? pincode;
  String? city;
  String? street;
  String? state;
  String? neighborhood;
  String? complement;
  String? roadno;
  String? entityId;
  String? createdAt;


  PropertyId(
      {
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

  factory PropertyId.fromJson(Map<String, dynamic> json) {
    return PropertyId(
      sId: json['_id'] ?? 'null',
      uniqueId: json['uniqueId'] ?? 'null',
      type: Type.fromJson(json['type'] ?? {}),
      purpose: Purpose.fromJson(json['purpose'] ?? {}),
      area: json['area'],
      furnished: json['furnished'],
      rooms: json['rooms'],
      pincode: json['pincode'],
      city: json['city'],
      street: json['street'],
      state: json['state'],
      neighborhood: json['neighborhood'],
      complement: json['complement'],
      roadno: json['roadno'],
      entityId: json['entityId'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['_id'] = sId;
    data['uniqueId'] = uniqueId;
    data['type'] = type.toJson();
    data['purpose'] = purpose.toJson();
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

  Type.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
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

  Purpose.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['status'] = status;
    return data;
  }
}
