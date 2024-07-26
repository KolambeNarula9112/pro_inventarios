import 'package:fabioo/clean_architecture/features/dependency_master/domain/entity/dependency_master.dart';

import '../../../../core/utils/typedef.dart';

class DependencyMasterModel extends DependencyMaster {
  const DependencyMasterModel({required super.id, required super.name});

  DependencyMasterModel.fromMap(DataMap map)
      : this(id: map['_id'], name: map['name']);
}
