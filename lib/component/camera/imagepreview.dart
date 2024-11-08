import 'dart:io';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../clean_architecture/core/utils/debugger.dart';
import '../../clean_architecture/core/utils/dialog.dart';
import '../../clean_architecture/core/utils/ss.dart';
import '../../model/inspectionModel/inspections_model.dart';
import '../../model/photos_model.dart';
import '../../utility/constants.dart';

class ImagePreview extends StatefulWidget {
  final String imagePath;
  final String? tabName, sideTabName;
  final int dependencyCurrentIndex, areaCurrentIndex;
  final Function? callback;

  const ImagePreview(
      {super.key,
      this.dependencyCurrentIndex = -1,
      this.areaCurrentIndex = -1,
      required this.imagePath,
      this.tabName,
      this.sideTabName,
      this.callback});

  @override
  State<ImagePreview> createState() => _ImagePreview();
}

class _ImagePreview extends State<ImagePreview> {
  List<PhotosModel> capturedPhotoFiles = [];
  late int dependencyCurrentIndex, areaCurrentIndex;
  int currentPhoto = 0;
  CarouselSliderController? carouselController;

  @override
  void initState() {
    super.initState();
    dependencyCurrentIndex = widget.dependencyCurrentIndex;
    areaCurrentIndex = widget.areaCurrentIndex;
    getPhotos();
    Debug("image_preview_capturedPhotoFiles", capturedPhotoFiles);
    //capturedPhotoFiles.where((e)=> e.image == widget.imagePath).
    int index =
        capturedPhotoFiles.indexWhere((e) => e.image == widget.imagePath);
    currentPhoto = index == -1 ? 0 : index;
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

    setState(() {});
  }

  // deletePhoto(PhotosModel itemToRemove) {
  //   List<PhotosModel> deletePhotoFiles = [];
  //   switch (widget.tabName) {
  //     case 'Dependencies':
  //       for (PhotosModel path
  //           in (Constants.inspection.dependencyPhotos ?? [])) {
  //         //capturedFiles.add(XFile(path.image!));
  //         if (itemToRemove.image != path.image) deletePhotoFiles.add(path);
  //       }
  //       Constants.inspection.dependencyPhotos = deletePhotoFiles;
  //       break;
  //     case 'DependencyCamera':
  //       for (PhotosModel path in (Constants.inspection
  //               .dependencies?[dependencyCurrentIndex].dependenciesPhotos ??
  //           [])) {
  //         //capturedFiles.add(XFile(path.image!));
  //         if (itemToRemove.image != path.image) deletePhotoFiles.add(path);
  //       }
  //       Constants.inspection.dependencies?[dependencyCurrentIndex]
  //           .dependenciesPhotos = deletePhotoFiles;
  //       break;
  //     case 'AreaCamera':
  //       for (PhotosModel path in (Constants
  //               .inspection
  //               .dependencies?[dependencyCurrentIndex]
  //               .areas?[areaCurrentIndex]
  //               .areasPhotos ??
  //           [])) {
  //         //capturedFiles.add(XFile(path.image!));
  //         if (itemToRemove.image != path.image) deletePhotoFiles.add(path);
  //       }
  //       Constants.inspection.dependencies?[dependencyCurrentIndex]
  //           .areas?[areaCurrentIndex].areasPhotos = deletePhotoFiles;
  //       break;
  //     case 'Basics':
  //       for (BasicInformation basicInfo
  //           in Constants.inspection.basicInformation ?? []) {
  //         if (basicInfo.metertype == widget.sideTabName) {
  //           int? index =
  //               Constants.inspection.basicInformation?.indexOf(basicInfo);
  //           for (PhotosModel path in basicInfo.basicPhotos ?? []) {
  //             //capturedFiles.add(XFile(path.image!));
  //             if (itemToRemove.image != path.image) {
  //               deletePhotoFiles.add(path);
  //             }
  //           }
  //
  //           if (index != null) {
  //             Constants.inspection.basicInformation?[index].basicPhotos =
  //                 deletePhotoFiles;
  //             Debug("basic_info_photo",
  //                 Constants.inspection.basicInformation?[index].basicPhotos);
  //           }
  //           break;
  //         }
  //       }
  //       break;
  //     default:
  //   }
  //   Debug("compare", [capturedPhotoFiles, deletePhotoFiles]);
  //   capturedPhotoFiles = deletePhotoFiles;
  //   Constants.myLocalDB
  //       .put(Constants.currentInspectionId, Constants.inspection.toJson());
  //   Debug("inspection_after_delete", Constants.inspection.basicInformation?[0].basicPhotos?.length);
  //   setState(() {});
  // }
  deleteMedia(int index) {
    switch (widget.tabName) {
      case 'Dependencies':
        capturedPhotoFiles.removeAt(index);
        break;
      case 'DependencyCamera':
        capturedPhotoFiles.removeAt(index);
        break;
      case 'AreaCamera':
        capturedPhotoFiles.removeAt(index);
        Constants.inspection.dependencies?[dependencyCurrentIndex]
            .areas?[areaCurrentIndex].areasPhotos
            ?.removeAt(index);
        break;
      case 'Basics':
        for (BasicInformation basicInfo
            in Constants.inspection.basicInformation ?? []) {
          if (basicInfo.metertype == widget.sideTabName) {
            capturedPhotoFiles.removeAt(index);
            break;
          }
        }
        break;
      default:
    }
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
                child: capturedPhotoFiles.isNotEmpty
                    ? CarouselSlider(
                        carouselController: carouselController,
                        options: CarouselOptions(
                            initialPage: currentPhoto,
                            onPageChanged: (index, reason) {
                              currentPhoto = index;
                              Debug.info(currentPhoto.toString());
                            }),
                        items: capturedPhotoFiles
                            .map((item) => Center(
                                child: Image.file(File(item.image!),
                                    fit: BoxFit.cover, width: 1000)))
                            .toList(),
                      )
                    : Center(child: Text('No image to preview'.trr))
                // Image.file(
                //         fit: BoxFit.fitHeight,
                //         File(
                //           widget.imagePath,
                //         ),
                //       ),
                ),
          capturedPhotoFiles.isNotEmpty ?  InkWell(
              onTap: () {
                //deletePhoto(capturedPhotoFiles[currentPhoto]);
                deleteDialog(context, () {
                  deleteMedia(currentPhoto);
                  widget.callback?.call(currentPhoto);
                });
              },
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.close),
              ),
            ): const SizedBox(),
            SizedBox(width: size.width! * 0.1),
          ],
        ),
      ),
    );
  }
}
