import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/clean_architecture/features/area_master/domain/entity/area_master.dart';

class AreaMasterModel extends AreaMaster {
  const AreaMasterModel({required super.id, required super.name});

  AreaMasterModel.fromMap(DataMap map)
      : this(id: map['_id'], name: map['name']);
}
