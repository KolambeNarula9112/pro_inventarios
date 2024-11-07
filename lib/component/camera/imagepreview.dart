import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../clean_architecture/core/utils/debugger.dart';
import '../../clean_architecture/core/utils/ss.dart';
import '../../model/inspectionModel/inspections_model.dart';
import '../../model/photos_model.dart';
import '../../utility/constants.dart';

class ImagePreview extends StatefulWidget {
  final String imagePath;
  final String? tabName, sideTabName;
  final int dependencyCurrentIndex, areaCurrentIndex;

  const ImagePreview(
      {super.key,
        this.dependencyCurrentIndex = -1,
        this.areaCurrentIndex = -1,
        required this.imagePath, this.tabName, this.sideTabName});

  @override
  State<ImagePreview> createState() => _ImagePreview();
}

class _ImagePreview extends State<ImagePreview> {
  List<PhotosModel> capturedPhotoFiles = [];
  late int dependencyCurrentIndex, areaCurrentIndex;
  bool dataFetched = false;
  @override
  void initState() {

    super.initState();
    dependencyCurrentIndex = widget.dependencyCurrentIndex;
    areaCurrentIndex = widget.areaCurrentIndex;
    getPhotos();
  }

  getPhotos() {
    capturedPhotoFiles = [];
    switch (widget.tabName) {
      case 'Dependencies':
        for (PhotosModel path
        in (Constants.inspection.dependencyPhotos ?? [])) {
          //capturedFiles.add(XFile(path.image!));
          capturedPhotoFiles.add(path);
        }
        Debug("camera_module_type_1",
            [Constants.inspection.dependencyPhotos, capturedPhotoFiles]);
        break;
      case 'DependencyCamera':
        for (PhotosModel path in (Constants.inspection
            .dependencies?[dependencyCurrentIndex].dependenciesPhotos ??
            [])) {
          //capturedFiles.add(XFile(path.image!));
          capturedPhotoFiles.add(path);
        }
        break;
      case 'AreaCamera':
        for (PhotosModel path in (Constants
            .inspection
            .dependencies?[dependencyCurrentIndex]
            .areas?[areaCurrentIndex]
            .areasPhotos ??
            [])) {
          //capturedFiles.add(XFile(path.image!));
          capturedPhotoFiles.add(path);
        }
        break;
      case 'Basics':
        for (BasicInformation basicInfo
        in Constants.inspection.basicInformation ?? []) {
          if (basicInfo.metertype == widget.sideTabName) {
            for (PhotosModel path in basicInfo.basicPhotos ?? []) {
              //capturedFiles.add(XFile(path.image!));
              capturedPhotoFiles.add(path);
            }
            break;
          }
        }
        break;
      default:
    }
    dataFetched = true;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Ss size = Ss(context);
    return Scaffold(
      //appBar: AppBar(
      // title: const Text(
      //   'Image Preview',
      // ),
      //),
      body: Padding(
        padding: EdgeInsets.only(top: size.height! * 0.08),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: size.width! * 0.1),
            InkWell(
              onTap: () => Get.back(),
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.arrow_back),
              ),
            ), //SizedBox(width: size.height! / 4
            Expanded(
              child: Image.file(
                fit: BoxFit.fitHeight,
                File(
                  widget.imagePath,
                ),
              ),
            ),
            SizedBox(width: 40),
            SizedBox(width: size.width! * 0.1),
          ],
        ),
      ),
    );
  }
}
