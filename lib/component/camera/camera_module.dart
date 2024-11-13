import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:camera/camera.dart';
import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/dialog.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/component/camera/camera.dart';
import 'package:fabioo/component/camera/imagepreview.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/model/photos_model.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'compare_camera.dart';

class CameraModule extends StatefulWidget {
  final String tabName, sideTabName;
  final int dependencyCurrentIndex, areaCurrentIndex;
  final String? id;
  final double parentWidth;
  final int gridSize;

  const CameraModule(
      {super.key,
      this.dependencyCurrentIndex = -1,
      this.areaCurrentIndex = -1,
      this.tabName = '',
      this.sideTabName = '',
      this.parentWidth = 444,
      this.gridSize = 5,
      this.id});

  @override
  CameraModuleState createState() => CameraModuleState();
}

class CameraModuleState extends State<CameraModule> {
  List<String> photoIds = [];

  //List<XFile?> capturedFiles = [];
  List<PhotosModel> capturedPhotoFiles = [];
  List<PhotosModel> capturedFilesForLocalDB = [];
  bool dataFetched = false;
  late int dependencyCurrentIndex, areaCurrentIndex;
  double thumbWidth = 10;

  @override
  void initState() {
    super.initState();
    thumbWidth = (widget.parentWidth / widget.gridSize) - 10;
    // Debug("camera_module_type", [
    //   widget.dependencyCurrentIndex,
    //   widget.areaCurrentIndex,
    //   widget.tabName,
    //   widget.sideTabName,
    //   Constants.myLocalDB.get(Constants.currentInspectionId),
    // ]);
    // Debug("camera_module_type_2", Constants.inspection.toJson());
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
  void didUpdateWidget(covariant CameraModule oldWidget) {
    super.didUpdateWidget(oldWidget);
    dependencyCurrentIndex = widget.dependencyCurrentIndex;
    areaCurrentIndex = widget.areaCurrentIndex;
    getPhotos();
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         crossAxisAlignment: CrossAxisAlignment.end,
  //         //mainAxisAlignment: MainAxisAlignment.end,
  //         children: [
  //           Padding(
  //             padding: const EdgeInsets.only(right: 8.0),
  //             child: GestureDetector(
  //               onTap: () async {},
  //               child: Column(
  //                 children: [
  //                   Text("kkjgkjg"),
  //                   Stack(children: [
  //                     Padding(
  //                       padding: const EdgeInsets.only(top: 8.0, right: 8.0),
  //                       child: Container(
  //                         color: Bw.deepBlue,
  //                         height: 73,
  //                         width: 97,
  //                       ),
  //                     ),
  //                     Positioned(
  //                       top: 0,
  //                       right: 0,
  //                       child: Image.asset(
  //                         color: Colors.transparent,
  //                         height: 20,
  //                         width: 20,
  //                         "assets/delete.png",
  //                       ),
  //                     ),
  //                   ]),
  //                 ],
  //               ),
  //             ),
  //           ),
  //           Padding(
  //             padding: const EdgeInsets.only(right: 8.0),
  //             child: Column(
  //               children: [
  //                 Text(""),
  //                 Stack(
  //                   children: [
  //                     Padding(
  //                       padding: const EdgeInsets.only(top: 8.0, right: 8.0),
  //                       child: Container(
  //                         color: Bw.deepBlue,
  //                         height: 73,
  //                         width: 97,
  //                       ),
  //                     ),
  //                     Positioned(
  //                       top: 0,
  //                       right: 0,
  //                       child: Image.asset(
  //                         color: Colors.white,
  //                         height: 20,
  //                         width: 20,
  //                         "assets/delete.png",
  //                       ),
  //                     ),
  //                   ],
  //                 )
  //               ],
  //             ),
  //           ),
  //         ],
  //       )
  //     ],
  //   );
  // }
  List<bool> deleteSelection = [];
  bool deleteMode = false;

  @override
  Widget build(BuildContext context) {
    //Debug("capturedPhotoFiles1",(capturedPhotoFiles.length+1));
    capturedFilesForLocalDB = [];
    return dataFetched
        ? Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () async {
                      if (!deleteMode) {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CameraPage(
                              onCapture:
                                  (XFile? capturedImage, XFile? capturedVideo) {
                                setState(() {
                                  // Add the captured image file
                                  if (capturedImage != null) {
                                    //capturedFiles.add(capturedImage);
                                    capturedPhotoFiles.add(PhotosModel(
                                        image: capturedImage.path,
                                        dateTime: DateTime.now()));
                                  }
                                  // Add the captured video file
                                  if (capturedVideo != null) {
                                    //capturedFiles.add(capturedVideo);
                                    capturedPhotoFiles.add(PhotosModel(
                                        image: capturedVideo.path,
                                        dateTime: DateTime.now()));
                                  }
                                });
                              },
                            ),
                          ),
                        );
                      }
                    },
                    child: Column(
                      children: [
                        deleteMode && deleteSelection.contains(true)
                            ? InkWell(
                                onTap: () {
                                  Debug("deleted_entry_", deleteSelection);
                                  deleteDialog(context, () {
                                    for (int i = deleteSelection.length - 1;
                                        i >= 0;
                                        i--) {
                                      if (deleteSelection[i]) deleteMedia(i);
                                    }

                                    if (capturedPhotoFiles.length <
                                        deleteSelection.length) {
                                      deleteMode = false;
                                      deleteSelection = List.filled(
                                          capturedPhotoFiles.length, false);
                                    }
                                  });
                                },
                                child: const Icon(Icons.delete,
                                    size: 20, color: Bw.deepBlue))
                            : Text("Photos".trr),
                        Stack(children: [
                          Padding(
                            padding:
                                const EdgeInsets.only(top: 8.0, right: 8.0),
                            child: Container(
                              //color: Bw.deepBlue,
                              height: thumbWidth,
                              width: thumbWidth,
                              decoration: const BoxDecoration(
                                color: Bw.deepBlue,
                                //borderRadius: BorderRadius.circular(3),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(25.0),
                                child:
                                    // Column(
                                    //   children: [
                                    //     Text(
                                    //         (widget.gridSize *
                                    //             (((capturedPhotoFiles.length + 1) /
                                    //                 widget.gridSize)
                                    //                 .ceil()) -
                                    //             (capturedPhotoFiles.length + 1))
                                    //             .toString(),
                                    //         style:
                                    //             TextStyle(color: Colors.white)),
                                    //     //Text((widget.gridSize - ((capturedPhotoFiles.length + 1)% widget.gridSize)).toString(),style: TextStyle(color: Colors.white))
                                    //   ],
                                    // )
                                    Image.asset("assets/camera.png"),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Image.asset(
                              color: Colors.transparent,
                              height: 20,
                              width: 20,
                              "assets/delete.png",
                            ),
                          ),
                        ]),
                      ],
                    ),
                  ),
                  //const SizedBox(width: 15),
                  // Display up to 3 items in the first row
                  for (int i = 0;
                      i < min(widget.gridSize - 1, capturedPhotoFiles.length);
                      i++)
                    _buildMediaWidget(i),

                  for (int i = 0;
                      i < widget.gridSize - 1 - capturedPhotoFiles.length;
                      i++)
                    SizedBox(height: 73, width: thumbWidth)
                ],
              ),
              // Display subsequent rows with up to 4 items each
              for (int i = widget.gridSize - 1, k = 0;
                  i < capturedPhotoFiles.length;
                  i += widget.gridSize, k++)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (int j = i;
                        j < min(i + widget.gridSize, capturedPhotoFiles.length);
                        j++)
                      _buildMediaWidget(j),
                    //Debug("capturedPhotoFiles",((capturedPhotoFiles.length+1)/widget.gridSize).ceil()-2);
                    if (k ==
                        ((capturedPhotoFiles.length + 1) / widget.gridSize)
                                .ceil() -
                            2)
                      for (int l = 0;
                          l <
                              widget.gridSize *
                                      (((capturedPhotoFiles.length + 1) /
                                              widget.gridSize)
                                          .ceil()) -
                                  (capturedPhotoFiles.length + 1);
                          l++)
                        //for(int l = 0;l< widget.gridSize - ((capturedPhotoFiles.length + 1)% widget.gridSize);l++)
                        SizedBox(height: 73, width: thumbWidth)
                  ],
                ),
            ],
          )
        : const Center(
            child: CircularProgressIndicator(),
          );
  }

  deleteMedia(int index) {
    Debug.info(index.toString());
    switch (widget.tabName) {
      case 'Dependencies':
        capturedPhotoFiles.removeAt(index);
        Constants.inspection.dependencyPhotos?.removeAt(index);
        break;
      case 'DependencyCamera':
        capturedPhotoFiles.removeAt(index);
        Constants
            .inspection.dependencies?[dependencyCurrentIndex].dependenciesPhotos
            ?.removeAt(index);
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
            int indexBasicInformation =
                Constants.inspection.basicInformation!.indexOf(basicInfo);
            capturedPhotoFiles.removeAt(index);
            Constants.inspection.basicInformation![indexBasicInformation]
                .basicPhotos!
                .removeAt(index);
            break;
          }
        }
        break;
      default:
    }
    setState(() {});
  }

  Widget _buildMediaWidget(int index) {
    // Calculate the column index within the row
    int colIndex = index % widget.gridSize;

    // Determine if it's the first column within the row
    bool isFirstColumn = colIndex == 0;

    // Determine if it's the second column within the row
    bool isSecondColumn = colIndex == 1;

    // Determine if it's the third column within the row
    bool isThirdColumn = colIndex == 2;

    // Determine if it's the fourth column within the row
    bool isFourthColumn = colIndex == 3;

    // Determine top padding for the first row
    double topPadding = index < widget.gridSize - 1 ? 14.0 : 10.0;

    // Determine the left and right padding based on the column index
    double leftPadding = isFirstColumn
        ? 5.0
        : (isSecondColumn ? 5.0 : (isThirdColumn ? 5.0 : 0.0));
    double rightPadding = isFourthColumn ? 1.0 : 0.0;

    capturedFilesForLocalDB.add(capturedPhotoFiles[index]);

    switch (widget.tabName) {
      case 'Dependencies':
        // Constants.inspection.dependencyPhotos = [];
        // capturedFilesForLocalDB
        //     .map((e) => Constants.inspection.dependencyPhotos!
        //         .add(PhotosModel(image: e., dateTime: DateTime.now())))
        //     .toList();
        Constants.inspection.dependencyPhotos = capturedFilesForLocalDB;
        Debug("const_insp", Constants.inspection.toJson());
        Constants.myLocalDB
            .put(Constants.currentInspectionId, Constants.inspection.toJson());
        debugPrint(
            jsonEncode(Constants.myLocalDB.get(Constants.currentInspectionId)),
            wrapWidth: 1000);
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
        // Constants.inspection.dependencies?[dependencyCurrentIndex]
        //     .dependenciesPhotos = [];
        // capturedFilesForLocalDB
        //     .map((e) => Constants.inspection
        //         .dependencies?[dependencyCurrentIndex].dependenciesPhotos!
        //         .add(PhotosModel(image: e, dateTime: DateTime.now())))
        //     .toList();
        Constants.inspection.dependencies?[dependencyCurrentIndex]
            .dependenciesPhotos = capturedFilesForLocalDB;
        Debug("dep_camera_inspection", Constants.inspection.toJson());
        Constants.myLocalDB
            .put(Constants.currentInspectionId, Constants.inspection.toJson());
        break;

      case 'AreaCamera':
        Constants.inspection.dependencies?[dependencyCurrentIndex]
            .areas?[areaCurrentIndex].areasPhotos = capturedFilesForLocalDB;
        // Constants.inspection.dependencies?[dependencyCurrentIndex]
        //     .areas?[areaCurrentIndex].areasPhotos = [];
        // capturedFilesForLocalDB
        //     .map((e) => Constants
        //         .inspection
        //         .dependencies?[dependencyCurrentIndex]
        //         .areas?[areaCurrentIndex]
        //         .areasPhotos!
        //         .add(PhotosModel(image: e, dateTime: DateTime.now())))
        //     .toList();
        Constants.myLocalDB
            .put(Constants.currentInspectionId, Constants.inspection.toJson());
        break;

      case 'Basics':
        BasicInformation info = BasicInformation();
        bool found = false;
        for (BasicInformation basicInfo
            in Constants.inspection.basicInformation ?? []) {
          if (basicInfo.metertype == widget.sideTabName) {
            basicInfo.basicPhotos = capturedFilesForLocalDB;
            // basicInfo.basicPhotos = [];
            // capturedFilesForLocalDB.map((e) {
            //   basicInfo.basicPhotos!
            //       .add(PhotosModel(image: e, dateTime: DateTime.now()));
            // }).toList();
            found = true;
          }
          debugPrint('@@1 $basicInfo');
        }
        if (!found) {
          info.metertype = widget.sideTabName;
          info.basicPhotos = capturedFilesForLocalDB;
          // info.basicPhotos = [];
          // capturedFilesForLocalDB.map((e) {
          //   info.basicPhotos!
          //       .add(PhotosModel(image: e, dateTime: DateTime.now()));
          // }).toList();
          (Constants.inspection.basicInformation ??= []).add(info);
          debugPrint('@@2 ${info.metertype}');
        }
        Constants.myLocalDB.put(
            Constants.currentInspectionId, (Constants.inspection.toJson()));
        debugPrint(
            '%^&*&^(*^( ${Constants.myLocalDB.get(Constants.currentInspectionId)}',
            wrapWidth: 1000);
        break;
      default:
    }

    return capturedPhotoFiles[index].image != null
        ? capturedPhotoFiles[index].image!.endsWith('.mp4')
            ? GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VideoPlayerWidget(
                        videoPath: capturedPhotoFiles[index].image!,
                      ),
                    ),
                  );
                },
                child: Column(
                  children: [
                    Text(""),
                    Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, right: 8.0),
                          child: SizedBox(
                            height: thumbWidth,
                            width: thumbWidth,
                            child: Stack(
                              children: [
                                VideoPlayerWidget(
                                  aspectRatio: 1,
                                  videoPath: capturedPhotoFiles[index].image!,
                                ),
                                const Center(
                                  child: Icon(
                                    Icons.play_arrow,
                                    size: 30,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () {
                              deleteDialog(context, () {
                                deleteMedia(index);
                              });
                            },
                            child: Image.asset(
                              height: 20,
                              width: 20,
                              "assets/delete.png",
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              )
            : Column(
                children: [
                  Text(""),
                  Stack(
                    children: [
                      GestureDetector(
                        onLongPress: () {
                          deleteSelection =
                              List.filled(capturedPhotoFiles.length, false);
                          setState(() {
                            deleteMode = !deleteMode;
                          });
                          //activate delete mode
                        },
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ImagePreview(
                                tabName: widget.tabName,
                                sideTabName: widget.sideTabName,
                                dependencyCurrentIndex:
                                    widget.dependencyCurrentIndex,
                                areaCurrentIndex: widget.areaCurrentIndex,
                                imagePath: capturedPhotoFiles[index].image!,
                                callback: (index) => deleteMedia(index),
                              ),
                            ),
                          );
                          //.then((onValue) => setState(() {}));
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8.0, right: 8.0),
                          child: Stack(
                            children: [
                              SizedBox(
                                height: thumbWidth,
                                width: thumbWidth,
                                child: Image.file(
                                  fit: BoxFit.fill,
                                  File(capturedPhotoFiles[index].image!),
                                ),
                              ),
                              if (Constants.inspection.type != null &&
                                  Constants.inspection.type == "check-out" &&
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
                                                      dependencyCurrentIndex: widget
                                                          .dependencyCurrentIndex,
                                                      areaCurrentIndex: widget
                                                          .areaCurrentIndex,
                                                      imageToCompare:
                                                          capturedPhotoFiles[
                                                              index],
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
                                      child: Image.asset("assets/compare.png",
                                          width: 30, height: 30),
                                    )),
                            ],
                          ),
                        ),
                      ),
                      deleteMode
                          ? const SizedBox()
                          : Positioned(
                              top: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () {
                                  deleteDialog(context, () {
                                    deleteMedia(index);
                                  });
                                },
                                child: Image.asset(
                                  height: 20,
                                  width: 20,
                                  "assets/delete.png",
                                ),
                              ),
                            ),
                      deleteMode
                          ? Positioned(
                              top: 7,
                              left: 0,
                              child: GestureDetector(
                                onTap: () {},
                                child: SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: Checkbox(
                                    value: deleteSelection[index],
                                    onChanged: (bool? value) {
                                      setState(() {
                                        deleteSelection[index] = value!;
                                      });
                                      Debug('deleteSelection', deleteSelection);
                                      // setState(() {
                                      // if (value == true) {
                                      // selectedItems.add(index);
                                      // } else {
                                      // selectedItems.remove(index);
                                      // }
                                      // });
                                    },
                                  ),
                                ),
                                // Image.asset(
                                //   height: 20,
                                //   width: 20,
                                //   "assets/delete.png",
                                // ),
                              ),
                            )
                          : const SizedBox(),
                    ],
                  )
                ],
              )
        : Container();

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
            child: capturedPhotoFiles[index].image != null
                ? capturedPhotoFiles[index].image!.endsWith('.mp4')
                    ? GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VideoPlayerWidget(
                                videoPath: capturedPhotoFiles[index].image!,
                              ),
                            ),
                          );
                        },
                        child: Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: VideoPlayerWidget(
                                videoPath: capturedPhotoFiles[index].image!,
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.only(right: 6.0),
                              child: Center(
                                child: Icon(
                                  Icons.play_arrow,
                                  size: 30,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: GestureDetector(
                                  onTap: () {
                                    deleteDialog(context, () {
                                      deleteMedia(index);
                                    });
                                  },
                                  //
                                  // onTap: () {
                                  //   Debug.info(index.toString());
                                  //   switch (widget.tabName) {
                                  //     case 'Dependencies':
                                  //       // for (var path in (Constants.inspection.dependencyPhotos ?? [])) {
                                  //       //   capturedFiles.add(XFile(path));
                                  //       // }
                                  //       capturedPhotoFiles.removeAt(index);
                                  //       Constants.inspection.dependencyPhotos
                                  //           ?.removeAt(index);
                                  //       break;
                                  //     case 'DependencyCamera':
                                  //       // for (var path in (Constants.inspection
                                  //       //     .dependencies?[dependencyCurrentIndex].dependenciesPhotos ??
                                  //       //     [])) {
                                  //       //   capturedFiles.add(XFile(path));
                                  //       // }
                                  //       capturedPhotoFiles.removeAt(index);
                                  //       Constants
                                  //           .inspection
                                  //           .dependencies?[dependencyCurrentIndex]
                                  //           .dependenciesPhotos
                                  //           ?.removeAt(index);
                                  //       break;
                                  //     case 'AreaCamera':
                                  //       // for (var path in (Constants
                                  //       //     .inspection
                                  //       //     .dependencies?[dependencyCurrentIndex]
                                  //       //     .areas?[areaCurrentIndex]
                                  //       //     .areasPhotos ??
                                  //       //     [])) {
                                  //       //   capturedFiles.add(XFile(path));
                                  //       // }
                                  //       capturedPhotoFiles.removeAt(index);
                                  //       Constants
                                  //           .inspection
                                  //           .dependencies?[dependencyCurrentIndex]
                                  //           .areas?[areaCurrentIndex]
                                  //           .areasPhotos
                                  //           ?.removeAt(index);
                                  //       break;
                                  //     case 'Basics':
                                  //       // for (BasicInformation basicInfo
                                  //       // in Constants.inspection.basicInformation ?? []) {
                                  //       //   if (basicInfo.metertype == widget.sideTabName) {
                                  //       //     for (var path in basicInfo.basicPhotos ?? []) {
                                  //       //       capturedFiles.add(XFile(path));
                                  //       //     }
                                  //       //     break;
                                  //       //   }
                                  //       // }
                                  //       for (BasicInformation basicInfo
                                  //           in Constants.inspection
                                  //                   .basicInformation ??
                                  //               []) {
                                  //         if (basicInfo.metertype ==
                                  //             widget.sideTabName) {
                                  //           int indexBasicInformation = Constants
                                  //               .inspection.basicInformation!
                                  //               .indexOf(basicInfo);
                                  //           capturedPhotoFiles.removeAt(index);
                                  //           Constants
                                  //               .inspection
                                  //               .basicInformation![
                                  //                   indexBasicInformation]
                                  //               .basicPhotos!
                                  //               .removeAt(index);
                                  //           // for (var path in basicInfo.basicPhotos ?? []) {
                                  //           //   capturedFiles.add(XFile(path));
                                  //           // }
                                  //           break;
                                  //         }
                                  //       }
                                  //       break;
                                  //     default:
                                  //   }
                                  //   setState(() {});
                                  // },
                                  //

                                  child: Image.asset(
                                    height: 20,
                                    width: 20,
                                    "assets/delete.png",
                                  )),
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
                                    imagePath: capturedPhotoFiles[index].image!,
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
                                    File(capturedPhotoFiles[index].image!),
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
                                                          imageToCompare:
                                                              capturedPhotoFiles[
                                                                  index],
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
                                  deleteDialog(context, () {
                                    deleteMedia(index);
                                  });
                                },
                                //
                                // onTap: () {
                                //   Debug.info(index.toString());
                                //   switch (widget.tabName) {
                                //     case 'Dependencies':
                                //       // for (var path in (Constants.inspection.dependencyPhotos ?? [])) {
                                //       //   capturedFiles.add(XFile(path));
                                //       // }
                                //       capturedPhotoFiles.removeAt(index);
                                //       Constants.inspection.dependencyPhotos
                                //           ?.removeAt(index);
                                //       break;
                                //     case 'DependencyCamera':
                                //       // for (var path in (Constants.inspection
                                //       //     .dependencies?[dependencyCurrentIndex].dependenciesPhotos ??
                                //       //     [])) {
                                //       //   capturedFiles.add(XFile(path));
                                //       // }
                                //       capturedPhotoFiles.removeAt(index);
                                //       Constants
                                //           .inspection
                                //           .dependencies?[dependencyCurrentIndex]
                                //           .dependenciesPhotos
                                //           ?.removeAt(index);
                                //       break;
                                //     case 'AreaCamera':
                                //       // for (var path in (Constants
                                //       //     .inspection
                                //       //     .dependencies?[dependencyCurrentIndex]
                                //       //     .areas?[areaCurrentIndex]
                                //       //     .areasPhotos ??
                                //       //     [])) {
                                //       //   capturedFiles.add(XFile(path));
                                //       // }
                                //       capturedPhotoFiles.removeAt(index);
                                //       Constants
                                //           .inspection
                                //           .dependencies?[dependencyCurrentIndex]
                                //           .areas?[areaCurrentIndex]
                                //           .areasPhotos
                                //           ?.removeAt(index);
                                //       break;
                                //     case 'Basics':
                                //       // for (BasicInformation basicInfo
                                //       // in Constants.inspection.basicInformation ?? []) {
                                //       //   if (basicInfo.metertype == widget.sideTabName) {
                                //       //     for (var path in basicInfo.basicPhotos ?? []) {
                                //       //       capturedFiles.add(XFile(path));
                                //       //     }
                                //       //     break;
                                //       //   }
                                //       // }
                                //       for (BasicInformation basicInfo
                                //           in Constants.inspection
                                //                   .basicInformation ??
                                //               []) {
                                //         if (basicInfo.metertype ==
                                //             widget.sideTabName) {
                                //           int indexBasicInformation = Constants
                                //               .inspection.basicInformation!
                                //               .indexOf(basicInfo);
                                //           capturedPhotoFiles.removeAt(index);
                                //           Constants
                                //               .inspection
                                //               .basicInformation![
                                //                   indexBasicInformation]
                                //               .basicPhotos!
                                //               .removeAt(index);
                                //           // for (var path in basicInfo.basicPhotos ?? []) {
                                //           //   capturedFiles.add(XFile(path));
                                //           // }
                                //           break;
                                //         }
                                //       }
                                //       break;
                                //     default:
                                //   }
                                //   setState(() {});
                                // },
                                //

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
