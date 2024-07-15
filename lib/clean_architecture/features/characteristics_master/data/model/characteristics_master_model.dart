import '../../../../core/utils/typedef.dart';
import '../../domain/entity/characteristics_master.dart';

class CharacteristicsMasterModel extends CharacteristicsMaster {
  const CharacteristicsMasterModel(
      {required super.id, required super.name, required super.values});

  CharacteristicsMasterModel.fromMap(DataMap map)
      : this(
            id: map['_id'],
            name: map['name'],
            values: map['values'] == null
                ? []
                : (map['values'] as List<dynamic>)
                    .map((e) => e.toString())
                    .toList());
}
