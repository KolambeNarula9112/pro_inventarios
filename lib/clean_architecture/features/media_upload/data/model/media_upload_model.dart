import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/clean_architecture/features/media_upload/domain/entity/media_upload.dart';
import 'package:uuid/uuid.dart';

class MediaUploadModel extends MediaUpload {
  const MediaUploadModel({required super.id, required super.url});

  MediaUploadModel.fromMap(DataMap map)
      : this(id: const Uuid().v1(), url: map['location'] as String);
}
