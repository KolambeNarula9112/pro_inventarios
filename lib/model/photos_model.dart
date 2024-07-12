import '../clean_architecture/core/utils/debugger.dart';

class PhotosModel {
  String? id;
  String? image;
  DateTime? dateTime;
  String? referenceImage;
  String? referenceImageId;
  DateTime? referenceImageDateTime;

  PhotosModel(
      {this.id,
      this.image,
      this.dateTime,
      this.referenceImage,
      this.referenceImageId,
      this.referenceImageDateTime});

  PhotosModel.fromJson(Map<dynamic, dynamic> json) {
    Debug("date_time_type", [
      (json['dateTime']).runtimeType,
      (json['referenceImageDateTime']).runtimeType,
      json['dateTime'],
      json['referenceImageDateTime']
    ]);
    id = json['_id'];
    image = json['image'];
    //dateTime = DateTime.now();
    dateTime = json['dateTime'] != null && json['dateTime'] != 'null'
        ? DateTime.parse(json['dateTime'])
        : null;
    referenceImage = json['referenceImage'];
    referenceImageId = json['referenceImageId'];
    //referenceImageDateTime = DateTime.now();
    referenceImageDateTime = json['referenceImageDateTime'] != null &&
            json['referenceImageDateTime'] != 'null'
        ? DateTime.parse(json['referenceImageDateTime'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['image'] = image;
    data['dateTime'] = dateTime.toString();
    data['referenceImage'] = referenceImage;
    data['referenceImageId'] = referenceImageId;
    data['referenceImageDateTime'] = referenceImageDateTime.toString();
    return data;
  }
}
