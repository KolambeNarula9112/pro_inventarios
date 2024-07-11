import 'dart:io';
import 'dart:math';
import 'package:camera/camera.dart';
import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/log.dart';
import 'package:fabioo/component/camera/camera.dart';
import 'package:fabioo/component/camera/imagepreview.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/model/photos_model.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../../../theme/color.dart';
import 'compare_camera.dart';

class CameraModule extends StatefulWidget {
  final String tabName, sideTabName;
  final int dependencyCurrentIndex, areaCurrentIndex;
  final String? id;

  const CameraModule(
      {super.key,
      this.dependencyCurrentIndex = -1,
      this.areaCurrentIndex = -1,
      this.tabName = '',
      this.sideTabName = '',
      this.id});

  @override
  CameraModuleState createState() => CameraModuleState();
}

class CameraModuleState extends State<CameraModule> {
  List<String> photoIds = [];
  List<XFile?> capturedFiles = [];
  List<String> capturedFilesForLocalDB = [];
  bool dataFetched = false;
  late int dependencyCurrentIndex, areaCurrentIndex;

  @override
  void initState() {
    super.initState();
    Debug("camera_module_type", [
      widget.dependencyCurrentIndex,
      widget.areaCurrentIndex,
      widget.tabName,
      widget.sideTabName
    ]);
    dependencyCurrentIndex = widget.dependencyCurrentIndex;
    areaCurrentIndex = widget.areaCurrentIndex;
    getPhotos();
  }

  getPhotos() {
    capturedFiles = [];
    switch (widget.tabName) {
      case 'Dependencies':
        for (PhotosModel path
            in (Constants.inspection.dependencyPhotos ?? [])) {
          capturedFiles.add(XFile(path.image!));
        }
        break;
      case 'DependencyCamera':
        for (PhotosModel path in (Constants.inspection
                .dependencies?[dependencyCurrentIndex].dependenciesPhotos ??
            [])) {
          capturedFiles.add(XFile(path.image!));
        }
        break;
      case 'AreaCamera':
        for (PhotosModel path in (Constants
                .inspection
                .dependencies?[dependencyCurrentIndex]
                .areas?[areaCurrentIndex]
                .areasPhotos ??
            [])) {
          capturedFiles.add(XFile(path.image!));
        }
        break;
      case 'Basics':
        for (BasicInformation basicInfo
            in Constants.inspection.basicInformation ?? []) {
          if (basicInfo.metertype == widget.sideTabName) {
            for (PhotosModel path in basicInfo.basicPhotos ?? []) {
              capturedFiles.add(XFile(path.image!));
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
  void didUpdateWidget(covariant CameraModule oldWidget) {
    super.didUpdateWidget(oldWidget);
    dependencyCurrentIndex = widget.dependencyCurrentIndex;
    areaCurrentIndex = widget.areaCurrentIndex;
    getPhotos();
  }

  @override
  Widget build(BuildContext context) {
    capturedFilesForLocalDB = [];
    return dataFetched
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CameraPage(
                            onCapture:
                                (XFile? capturedImage, XFile? capturedVideo) {
                              setState(() {
                                // Add the captured image file
                                if (capturedImage != null) {
                                  capturedFiles.add(capturedImage);
                                }
                                // Add the captured video file
                                if (capturedVideo != null) {
                                  capturedFiles.add(capturedVideo);
                                }
                              });
                            },
                          ),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        const Text(
                          "Photos",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        Container(
                          height: 77,
                          width: 105,
                          decoration: BoxDecoration(
                            color: Bw.deepBlue,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(25.0),
                            child: Image.asset("assets/camera.png"),
                          ),
                        ),
                      ],
                    ),
                  ),
                  //const SizedBox(width: 15),
                  // Display up to 3 items in the first row
                  for (int i = 0; i < min(3, capturedFiles.length); i++)
                    _buildMediaWidget(i),
                ],
              ),
              // Display subsequent rows with up to 4 items each
              for (int i = 3; i < capturedFiles.length; i += 4)
                Row(
                  children: [
                    for (int j = i; j < min(i + 4, capturedFiles.length); j++)
                      _buildMediaWidget(j),
                  ],
                ),
            ],
          )
        : const Center(
            child: CircularProgressIndicator(),
          );
  }

  Widget _buildMediaWidget(int index) {
    // Calculate the column index within the row
    int colIndex = index % 4;

    // Determine if it's the first column within the row
    bool isFirstColumn = colIndex == 0;

    // Determine if it's the second column within the row
    bool isSecondColumn = colIndex == 1;

    // Determine if it's the third column within the row
    bool isThirdColumn = colIndex == 2;

    // Determine if it's the fourth column within the row
    bool isFourthColumn = colIndex == 3;

    // Determine top padding for the first row
    double topPadding = index < 3 ? 14.0 : 10.0;

    // Determine the left and right padding based on the column index
    double leftPadding = isFirstColumn
        ? 15.0
        : (isSecondColumn ? 15.0 : (isThirdColumn ? 15.0 : 0.0));
    double rightPadding = isFourthColumn ? 1.0 : 0.0;

    capturedFilesForLocalDB.add(capturedFiles[index]!.path);

    switch (widget.tabName) {
      case 'Dependencies':
        capturedFilesForLocalDB
            .map((e) => Constants.inspection.dependencyPhotos!
                .add(PhotosModel(image: e, dateTime: DateTime.now())))
            .toList();
        //Constants.inspection.dependencyPhotos = capturedFilesForLocalDB;
        Constants.myLocalDB
            .put(Constants.currentInspectionId, Constants.inspection.toJson());
        break;

      case 'DependencyCamera':
        // capturedFilesForLocalDB.map((e) {
        //   Constants.inspection.dependencies?[dependencyCurrentIndex]
        //       .dependenciesPhotos = Constants.inspection
        //           .dependencies?[dependencyCurrentIndex].dependenciesPhotos ??
        //       [];
        //   Constants.inspection.dependencies?[dependencyCurrentIndex]
        //       .dependenciesPhotos!
        //       .add(ConformityPhotos(image: e));
        // }).toList();
        capturedFilesForLocalDB
            .map((e) => Constants.inspection
                .dependencies?[dependencyCurrentIndex].dependenciesPhotos!
                .add(PhotosModel(image: e, dateTime: DateTime.now())))
            .toList();
        // Constants.inspection.dependencies?[dependencyCurrentIndex]
        //     .dependenciesPhotos = capturedFilesForLocalDB;

        Constants.myLocalDB
            .put(Constants.currentInspectionId, Constants.inspection.toJson());
        break;

      case 'AreaCamera':
        // Constants.inspection.dependencies?[dependencyCurrentIndex]
        //     .areas?[areaCurrentIndex].areasPhotos = capturedFilesForLocalDB;
        capturedFilesForLocalDB
            .map((e) => Constants
                .inspection
                .dependencies?[dependencyCurrentIndex]
                .areas?[areaCurrentIndex]
                .areasPhotos!
                .add(PhotosModel(image: e, dateTime: DateTime.now())))
            .toList();
        Constants.myLocalDB
            .put(Constants.currentInspectionId, Constants.inspection.toJson());
        break;

      case 'Basics':
        BasicInformation info = BasicInformation();
        bool found = false;
        for (BasicInformation basicInfo
            in Constants.inspection.basicInformation ?? []) {
          if (basicInfo.metertype == widget.sideTabName) {
            //basicInfo.basicPhotos = capturedFilesForLocalDB;
            capturedFilesForLocalDB.map((e) {
              basicInfo.basicPhotos ??= [];
              basicInfo.basicPhotos!
                  .add(PhotosModel(image: e, dateTime: DateTime.now()));
            }).toList();
            found = true;
          }
          debugPrint('@@1 $basicInfo');
        }
        if (!found) {
          info.metertype = widget.sideTabName;
          //info.basicPhotos = capturedFilesForLocalDB;
          capturedFilesForLocalDB.map((e) {
            info.basicPhotos ??= [];
            info.basicPhotos!
                .add(PhotosModel(image: e, dateTime: DateTime.now()));
          }).toList();
          (Constants.inspection.basicInformation ??= []).add(info);
          debugPrint('@@2 ${info.metertype}');
        }
        Constants.myLocalDB.put(
            Constants.currentInspectionId, (Constants.inspection.toJson()));
        debugPrint(
            '%^&*&^(*^( ${Constants.myLocalDB.get(Constants.currentInspectionId)}');

        break;
      default:
    }

    return Container(
      padding: EdgeInsets.only(
        left: leftPadding,
        right: rightPadding,
        top: topPadding,
      ),
      child: Column(
        children: [
          SizedBox(
            height: 85,
            width: 115,
            child: capturedFiles[index] != null
                ? capturedFiles[index]!.path.endsWith('.mp4')
                    ? GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VideoPlayerWidget(
                                videoPath: capturedFiles[index]!.path,
                              ),
                            ),
                          );
                        },
                        child: Stack(
                          children: [
                            VideoPlayerWidget(
                              videoPath: capturedFiles[index]!.path,
                            ),
                            const Center(
                              child: Icon(
                                Icons.play_arrow,
                                size: 50,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      )
                    : Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ImagePreview(
                                    imagePath: capturedFiles[index]!.path,
                                  ),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(6),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.file(
                                    File(capturedFiles[index]!.path),
                                  ),
                                  if (Constants.inspection.type != null &&
                                      Constants.inspection.type ==
                                          "check-out" &&
                                      (widget.dependencyCurrentIndex != -1 ||
                                          widget.areaCurrentIndex != -1))
                                    Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: InkWell(
                                          onTap: () async {
                                            // Open Camera with blurry background

                                            await Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        CompareCameraPage(
                                                          dependencyCurrentIndex:
                                                              widget
                                                                  .dependencyCurrentIndex,
                                                          areaCurrentIndex: widget
                                                              .areaCurrentIndex,
                                                          imagePathToCompare:
                                                              capturedFiles[
                                                                      index]!
                                                                  .path,
                                                          onCapture: (XFile?
                                                                  capturedImage,
                                                              XFile?
                                                                  capturedVideo) {
                                                            // setState(() {
                                                            //   // Add the captured image file
                                                            //   if (capturedImage !=
                                                            //       null) {
                                                            //     capturedFiles.add(
                                                            //         capturedImage);
                                                            //   }
                                                            //   // Add the captured video file
                                                            //   if (capturedVideo !=
                                                            //       null) {
                                                            //     capturedFiles.add(
                                                            //         capturedVideo);
                                                            //   }
                                                            // });
                                                          },
                                                        )));
                                          },
                                          child: Image.asset(
                                              "assets/compare.png",
                                              width: 30,
                                              height: 30),
                                        )),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: GestureDetector(
                                onTap: () {
                                  Debug.info(index.toString());
                                  switch (widget.tabName) {
                                    case 'Dependencies':
                                      // for (var path in (Constants.inspection.dependencyPhotos ?? [])) {
                                      //   capturedFiles.add(XFile(path));
                                      // }
                                      capturedFiles.removeAt(index);
                                      Constants.inspection.dependencyPhotos
                                          ?.removeAt(index);
                                      break;
                                    case 'DependencyCamera':
                                      // for (var path in (Constants.inspection
                                      //     .dependencies?[dependencyCurrentIndex].dependenciesPhotos ??
                                      //     [])) {
                                      //   capturedFiles.add(XFile(path));
                                      // }
                                      capturedFiles.removeAt(index);
                                      Constants
                                          .inspection
                                          .dependencies?[dependencyCurrentIndex]
                                          .dependenciesPhotos
                                          ?.removeAt(index);
                                      break;
                                    case 'AreaCamera':
                                      // for (var path in (Constants
                                      //     .inspection
                                      //     .dependencies?[dependencyCurrentIndex]
                                      //     .areas?[areaCurrentIndex]
                                      //     .areasPhotos ??
                                      //     [])) {
                                      //   capturedFiles.add(XFile(path));
                                      // }
                                      capturedFiles.removeAt(index);
                                      Constants
                                          .inspection
                                          .dependencies?[dependencyCurrentIndex]
                                          .areas?[areaCurrentIndex]
                                          .areasPhotos
                                          ?.removeAt(index);
                                      break;
                                    case 'Basics':
                                      // for (BasicInformation basicInfo
                                      // in Constants.inspection.basicInformation ?? []) {
                                      //   if (basicInfo.metertype == widget.sideTabName) {
                                      //     for (var path in basicInfo.basicPhotos ?? []) {
                                      //       capturedFiles.add(XFile(path));
                                      //     }
                                      //     break;
                                      //   }
                                      // }
                                      for (BasicInformation basicInfo
                                          in Constants.inspection
                                                  .basicInformation ??
                                              []) {
                                        if (basicInfo.metertype ==
                                            widget.sideTabName) {
                                          int indexBasicInformation = Constants
                                              .inspection.basicInformation!
                                              .indexOf(basicInfo);
                                          capturedFiles.removeAt(index);
                                          Constants
                                              .inspection
                                              .basicInformation![
                                                  indexBasicInformation]
                                              .basicPhotos!
                                              .removeAt(index);
                                          // for (var path in basicInfo.basicPhotos ?? []) {
                                          //   capturedFiles.add(XFile(path));
                                          // }
                                          break;
                                        }
                                      }
                                      break;
                                    default:
                                  }
                                  setState(() {});
                                },
                                child: Image.asset(
                                  height: 20,
                                  width: 20,
                                  "assets/delete.png",
                                )),
                          )
                        ],
                      )
                : Container(),
          ),
        ],
      ),
    );
  }
}
