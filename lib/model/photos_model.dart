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
    id = json['_id'];
    image = json['image'];
    dateTime =
        json['dateTime'] != null ? DateTime.parse(json['dateTime']) : null;
    referenceImage = json['referenceImage'];
    referenceImageId = json['referenceImageId'];
    referenceImageDateTime = json['referenceImageDateTime'] != null
        ? DateTime.parse(json['referenceImageDateTime'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['image'] = image;
    data['dateTime'] = dateTime;
    data['referenceImage'] = referenceImage;
    data['referenceImageId'] = referenceImageId;
    data['referenceImageDateTime'] = referenceImageDateTime;
    return data;
  }
}
