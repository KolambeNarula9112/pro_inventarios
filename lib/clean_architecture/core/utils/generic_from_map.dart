import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/features/area_master/data/domain/area_master_model.dart';
import 'package:fabioo/clean_architecture/features/characteristics_master/data/model/characteristics_master_model.dart';
import 'package:fabioo/clean_architecture/features/dependency_master/data/model/dependency_master_model.dart';
import 'package:fabioo/clean_architecture/features/media_upload/data/model/media_upload_model.dart';
import 'package:fabioo/model/user.dart';
import '../../../model/inspectionModel/inspections_model.dart';

class Generic {
  static T fromMap<T>(dynamic json) {
    try {
      if (T == MediaUploadModel) {
        return MediaUploadModel.fromMap(json) as T;
      } else if (T == CharacteristicsMasterModel) {
        return CharacteristicsMasterModel.fromMap(json) as T;
      } else if (T == Inspection) {
        return Inspection.fromJson(json) as T;
      } else if (T == User) {
        return User.fromJson(json) as T;
      } else if (T == DependencyMasterModel) {
        return DependencyMasterModel.fromMap(json) as T;
      } else if (T == AreaMasterModel) {
        return AreaMasterModel.fromMap(json) as T;
      } else {
        throw Exception("Unknown class");
      }
    } catch (e) {
      Debug("cast_error_fromMap", e);
      throw FormatException('Error parsing data for model $T: $e');
      // throw Exception(e);
    }
  }
}
