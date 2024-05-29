import 'dart:convert';

import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';

class TemplateModel extends Inspection {
  final String id;
  final String? name;
  final DateTime? addedAt;

  TemplateModel({required this.id, required this.name, required this.addedAt});

  TemplateModel.fromMap(DataMap map)
      : this(
            id: map['id'] ?? '',
            name: map['name'] as String,
            addedAt: map['addedAt']);

  factory TemplateModel.fromJson(String source) =>
      TemplateModel.fromMap(jsonDecode(source) as DataMap);

  DataMap toMap() => {'id': id, 'name': name, 'addedAt': addedAt};

  String toJsonT() => jsonEncode(toMap());
}
