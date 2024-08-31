import 'dart:io';
import 'dart:math';
import 'package:fabioo/clean_architecture/core/base_components/select_control.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/component/camera/camera.dart';
import 'package:fabioo/component/camera/imagepreview.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/model/photos_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/theme/blue_white.dart';
import '../../core/utils/full_screen_keyboard.dart';
import 'common.dart';

int gridSize = 4;

class EditNonConformities extends StatefulWidget {
  final NonConformities nonConf;
  final int dependencyCurrentIndex;
  final int areaCurrentIndex;
  final PhotosModel? nonConfPhoto1;
  final PhotosModel? nonConfPhoto2;
  final bool isCheckin;

  const EditNonConformities(
      {super.key,
      required this.nonConf,
      this.dependencyCurrentIndex = -1,
      this.areaCurrentIndex = -1,
      this.nonConfPhoto1,
      this.nonConfPhoto2,
      this.isCheckin = false});

  @override
  State<EditNonConformities> createState() => _EditNonConformitiesState();
}

class _EditNonConformitiesState extends State<EditNonConformities> {
  List<PhotosModel> capturedFilesForLocalDB = [];
  NonConformities? nonConformities = NonConformities();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController costController = TextEditingController();
  bool resolved = false;
  String errorMessage = "";

  @override
  void initState() {
    super.initState();
    Debug("conference_type", widget.nonConf.toJson());
    resolved = widget.nonConf.resolved ?? false;
    descriptionController.text = widget.nonConf.description ?? '';
    nonConformities?.description = widget.nonConf.description ?? '';
    costController.text =
        widget.nonConf.cost == null ? '' : widget.nonConf.cost.toString();

    capturedFilesForLocalDB =
        widget.nonConf.dependenciesConformitiesPhotos ?? [];
    // if (widget.nonConf.dependenciesConformitiesPhotos != null &&
    //     widget.nonConf.dependenciesConformitiesPhotos!.isNotEmpty) {
    //   List<String> img = [];
    //   widget.nonConf.dependenciesConformitiesPhotos =
    //       widget.nonConf.dependenciesConformitiesPhotos ?? [];
    //   widget.nonConf.dependenciesConformitiesPhotos!.map((e) {
    //     if (e.image != null) img.add(e.image!);
    //   }).toList();
    //   capturedFilesForLocalDB = img;
    //}

    if (widget.nonConfPhoto2 != null) {
      nonConformities?.type = 'Owner Responsible';
      capturedFilesForLocalDB = [widget.nonConfPhoto2!];
    }
  }

  callback(capturedFiles) {
    Debug("captured_files", capturedFiles);
    setState(() {
      capturedFilesForLocalDB = capturedFiles;
    });
  }

  @override
  Widget build(BuildContext context) {
    // List<String> img = [];
    // widget.nonConf.dependenciesConformitiesPhotos =
    //     widget.nonConf.dependenciesConformitiesPhotos ?? [];
    // widget.nonConf.dependenciesConformitiesPhotos!.map((e) {
    //   if (e.image != null) img.add(e.image!);
    // }).toList();
    List<PhotosModel> img = widget.nonConf.dependenciesConformitiesPhotos ?? [];
    return AlertDialog(
      surfaceTintColor: Colors.white,
      scrollable: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Description',
                style: TextConstants.headingTextStyle1.copyWith(
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: descriptionController,
                cursorColor: Colors.black,
                keyboardType: TextInputType.multiline,
                minLines: 1,
                maxLines: 4,
                onTap: () {
                  fullScreenKeyboard(context, descriptionController.text,
                      (text) {
                    descriptionController.text = text;
                    nonConformities?.description = text;
                  });
                },
                // onChanged: (val) {
                //   nonConformities?.description = val;
                // },
                decoration: InputDecoration(
                  hintText: 'Write Description'.trr,
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black.withOpacity(0.3),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: const BorderSide(
                          width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: const BorderSide(
                          width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))),
                ),
              ),
              const SizedBox(height: 10),
              errorMessage.isEmpty
                  ? const SizedBox()
                  : Text(
                      errorMessage,
                      style: const TextStyle(color: Colors.red),
                    ),
              if (Constants.inspection.type == "conference")
                Row(
                  children: [
                    const Text("Resolved"),
                    const SizedBox(width: 5),
                    Checkbox(
                        visualDensity: const VisualDensity(horizontal: -4),
                        value: resolved ?? false,
                        onChanged: (bool? val) => setState(() {
                              resolved = !resolved;
                            })
                        //{
                        // if (widget.areaCurrentIndex == -1) {
                        // } else {
                        //   final index = Constants
                        //       .inspection
                        //       .dependencies![widget.dependencyCurrentIndex]
                        //       .areas![widget.areaCurrentIndex]
                        //       .nonConformities!
                        //       .indexOf(widget.nonConf);
                        //
                        //   Constants
                        //       .inspection
                        //       .dependencies![widget.dependencyCurrentIndex]
                        //       .areas![widget.areaCurrentIndex]
                        //       .nonConformities![index]
                        //       .resolved = widget.nonConf.resolved ==
                        //           null
                        //       ? true
                        //       : !widget.nonConf.resolved!;
                        //
                        //   Constants.myLocalDB
                        //       .put(Constants.currentInspectionId,
                        //           Constants.inspection.toJson())
                        //       .then((value) => setState(() {}))
                        //       .onError((error, stackTrace) => Debug(
                        //           "area_non_conformity_resolved_save_error",
                        //           error));
                        // }
                        //}
                        ),
                  ],
                ),
              const SizedBox(height: 10),
              if (widget.nonConfPhoto2 != null)
                Image.file(
                  File(widget.nonConfPhoto2!.image!),
                  width: 100,
                  height: 100,
                )
              else
                CameraModule2(
                  initPhotos: img,
                  callback: callback,
                ),
              const SizedBox(height: 10),
              widget.nonConfPhoto2 == null
                  ? SizedBox()
                  : Column(
                      children: [
                        SelectControl(getIndex: (index) {
                          switch (index) {
                            case 0:
                              nonConformities?.type = 'Owner Responsible';
                              break;
                            case 1:
                              nonConformities?.type = 'Renter Responsible';
                              break;
                            case 2:
                              nonConformities?.type = 'Same Condition';
                              break;
                          }
                        }),
                        const SizedBox(height: 10),
                      ],
                    ),
              TextFormField(
                keyboardType: TextInputType.number,
                controller: costController,
                cursorColor: Colors.black,
                minLines: 1,
                maxLines: 4,
                onTap: () {
                  fullScreenKeyboard(context, costController.text, (text) {
                    costController.text = text;
                  });
                },
                // onChanged: (val) {
                //   nonConformities?.cost = int.tryParse(val) ?? 0;
                // },
                decoration: InputDecoration(
                  hintText: 'Cost',
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black.withOpacity(0.3),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: const BorderSide(
                          width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: const BorderSide(
                          width: 0.5, color: Color.fromRGBO(166, 166, 166, 1))),
                ),
              ),
            ],
          ),
        ),
      ),
      contentPadding: const EdgeInsets.only(top: 15, left: 15, right: 15),
      actionsPadding: const EdgeInsets.only(bottom: 20, right: 20, top: 5),
      actions: [
        GestureDetector(
          onTap: () {
            popScreen(context);
          },
          child: Text(
            'Cancel',
            style: setTextStyle(15, FontWeight.w400),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {
            if (capturedFilesForLocalDB.isNotEmpty) {
              nonConformities?.dependenciesConformitiesPhotos ??= [];
              // capturedFilesForLocalDB.map((e) {
              //   nonConformities?.dependenciesConformitiesPhotos!
              //       .add(PhotosModel(image: e));
              // }).toList();
              nonConformities?.dependenciesConformitiesPhotos =
                  capturedFilesForLocalDB;
            }
            if (costController.text.isNotEmpty) {
              final int? costInt = int.tryParse(costController.text);
              final double? costDouble = double.tryParse(costController.text);
              if (costInt != null) {
                nonConformities?.cost = costInt;
              } else {
                if (costDouble != null) {
                  nonConformities?.cost = costDouble.floor();
                }
              }
            }

            nonConformities?.resolved =
                Constants.inspection.type == 'conference' ? resolved : false;

            nonConformities?.checkout =
                widget.nonConfPhoto2 != null ? true : false;

            if (widget.areaCurrentIndex == -1) {
              if (nonConformities?.description != null ||
                  nonConformities?.dependenciesConformitiesPhotos != null) {
                Constants
                    .inspection
                    .dependencies?[widget.dependencyCurrentIndex]
                    .nonConformities ??= [];
                if (widget.nonConf.id != null) {
                  Constants
                              .inspection
                              .dependencies?[widget.dependencyCurrentIndex]
                              .nonConformities![
                          Constants
                              .inspection
                              .dependencies![widget.dependencyCurrentIndex]
                              .nonConformities!
                              .indexWhere((nc) => nc.id == widget.nonConf.id)] =
                      nonConformities!;
                }

                // Constants
                //     .inspection
                //     .dependencies?[widget.dependencyCurrentIndex]
                //     .nonConformities!
                //     .add(nonConformities!);
                Constants.myLocalDB.put(Constants.currentInspectionId,
                    Constants.inspection.toJson());
              }
            } else {
              if (nonConformities?.description != null ||
                  nonConformities?.dependenciesConformitiesPhotos != null) {
                Constants
                    .inspection
                    .dependencies?[widget.dependencyCurrentIndex]
                    .areas?[widget.areaCurrentIndex]
                    .nonConformities ??= [];
                // Constants
                //     .inspection
                //     .dependencies?[widget.dependencyCurrentIndex]
                //     .areas?[widget.areaCurrentIndex]
                //     .nonConformities!
                //     .add(nonConformities!);
                Constants
                            .inspection
                            .dependencies![widget.dependencyCurrentIndex]
                            .areas![widget.areaCurrentIndex]
                            .nonConformities![
                        Constants
                            .inspection
                            .dependencies![widget.dependencyCurrentIndex]
                            .areas![widget.areaCurrentIndex]
                            .nonConformities!
                            .indexWhere((nc) => nc.id == widget.nonConf.id)] =
                    nonConformities!;
              }

              Constants.myLocalDB.put(
                  Constants.currentInspectionId, Constants.inspection.toJson());
              Debug("non_conformity_after_save",
                  [Constants.myLocalDB.get(Constants.currentInspectionId)]);
            }
            popScreen(context);
          },
          child: Text(
            'Submit',
            style: setTextStyle(15, FontWeight.w700, AppColors.primary),
          ),
        ),
      ],
    );
  }
}

class CameraModule2 extends StatefulWidget {
  final List<PhotosModel>? initPhotos;
  final Function callback;

  const CameraModule2({super.key, this.initPhotos, required this.callback});

  @override
  State<CameraModule2> createState() => _CameraModule2State();
}

class _CameraModule2State extends State<CameraModule2> {
  List<PhotosModel> capturedPhotoFiles = [];
  List<PhotosModel> capturedFilesForLocalDB = [];
  double thumbWidth = (480 / 4) - 20;

  @override
  void initState() {
    // if (widget.initPhotos != null && widget.initPhotos!.isNotEmpty) {
    //   capturedFilesForLocalDB = widget.initPhotos!;
    //   widget.initPhotos!.map((e) {
    //     capturedFiles.add(XFile(e));
    //   }).toList();
    // }
    capturedFilesForLocalDB = widget.initPhotos!;
    capturedPhotoFiles = widget.initPhotos!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CameraPage(
                      onCapture: (XFile? capturedImage, XFile? capturedVideo) {
                        setState(() {
                          // Add the captured image file
                          if (capturedImage != null) {
                            //capturedPhotoFiles.add(capturedImage);
                            PhotosModel capturedPhoto = PhotosModel(
                                image: capturedImage.path,
                                dateTime: DateTime.now());
                            capturedPhotoFiles.add(capturedPhoto);
                            capturedFilesForLocalDB.add(capturedPhoto);
                          }
                          // Add the captured video file
                          if (capturedVideo != null) {
                            //capturedFiles.add(capturedVideo);
                            PhotosModel capturedVideoObj = PhotosModel(
                                image: capturedVideo.path,
                                dateTime: DateTime.now());
                            capturedPhotoFiles.add(capturedVideoObj);
                            capturedFilesForLocalDB.add(capturedVideoObj);
                          }
                          widget.callback(capturedFilesForLocalDB);
                        });
                      },
                    ),
                  ),
                );
              },
              child: Column(
                children: [
                  Text("Photos".trr),
                  Stack(children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0, right: 8.0),
                      child: Container(
                        //color: Bw.deepBlue,
                        height: 85,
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
                              //         (5 *
                              //                     (((capturedPhotoFiles
                              //                                     .length +
                              //                                 1) /
                              //                             widget.gridSize)
                              //                         .ceil()) -
                              //                 (capturedPhotoFiles.length +
                              //                     1))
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
            for (int i = 0;
                i < min(gridSize - 1, capturedPhotoFiles.length);
                i++)
              buildMediaWidget(i, capturedPhotoFiles[i], context),
            for (int i = 0; i < gridSize - 1 - capturedPhotoFiles.length; i++)
              SizedBox(height: 73, width: thumbWidth),
          ],
        ),

        for (int i = gridSize - 1, k = 0;
            i < capturedPhotoFiles.length;
            i += gridSize, k++)
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            for (int j = i;
                j < min(i + gridSize, capturedPhotoFiles.length);
                j++)
              buildMediaWidget(j, capturedPhotoFiles[i], context)
          ]),

        // const Text(
        //   "Photos",
        //   style: TextStyle(
        //     fontSize: 12,
        //     fontWeight: FontWeight.w600,
        //     color: Colors.black,
        //   ),
        // ),
        // Wrap(
        //   spacing: 10,
        //   runSpacing: 15,
        //   children: [
        //     GestureDetector(
        //       onTap: () async {
        //         await Navigator.push(
        //           context,
        //           MaterialPageRoute(
        //             builder: (context) => CameraPage(
        //               onCapture: (XFile? capturedImage, XFile? capturedVideo) {
        //                 setState(() {
        //                   // Add the captured image file
        //                   if (capturedImage != null) {
        //                     // capturedFiles.add(capturedImage);
        //                     // capturedFilesForLocalDB.add(capturedImage.path);
        //
        //                     PhotosModel capturedPhoto = PhotosModel(
        //                         image: capturedImage.path,
        //                         dateTime: DateTime.now());
        //                     capturedPhotoFiles.add(capturedPhoto);
        //                     capturedFilesForLocalDB.add(capturedPhoto);
        //                   }
        //                   // Add the captured video file
        //                   if (capturedVideo != null) {
        //                     // capturedFiles.add(capturedVideo);
        //                     // capturedFilesForLocalDB.add(capturedVideo.path);
        //                     PhotosModel capturedVideoObj = PhotosModel(
        //                         image: capturedVideo.path,
        //                         dateTime: DateTime.now());
        //                     capturedPhotoFiles.add(capturedVideoObj);
        //                     capturedFilesForLocalDB.add(capturedVideoObj);
        //                   }
        //                   widget.callback(capturedFilesForLocalDB);
        //                 });
        //               },
        //             ),
        //           ),
        //         );
        //       },
        //       child: Container(
        //         height: 77,
        //         width: 105,
        //         decoration: BoxDecoration(
        //           color: Bw.deepBlue,
        //           borderRadius: BorderRadius.circular(3),
        //         ),
        //         child: Padding(
        //           padding: const EdgeInsets.all(25.0),
        //           child: Image.asset("assets/camera.png"),
        //         ),
        //       ),
        //     ),
        //     for (PhotosModel file in capturedPhotoFiles)
        //       file.image!.endsWith('.mp4')
        //           ? SizedBox(
        //               height: 85,
        //               width: 112,
        //               child: GestureDetector(
        //                 onTap: () {
        //                   Navigator.push(
        //                     context,
        //                     MaterialPageRoute(
        //                       builder: (context) => VideoPlayerWidget(
        //                         videoPath: file.image!,
        //                       ),
        //                     ),
        //                   );
        //                 },
        //                 child: Stack(
        //                   children: [
        //                     VideoPlayerWidget(
        //                       videoPath: file.image!,
        //                       aspectRatio: 112 / 85,
        //                     ),
        //                     const Center(
        //                       child: Icon(
        //                         Icons.play_arrow,
        //                         size: 50,
        //                         color: Colors.white,
        //                       ),
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //             )
        //           : SizedBox(
        //               height: 85,
        //               width: 112,
        //               child: GestureDetector(
        //                 onTap: () {
        //                   Navigator.push(
        //                     context,
        //                     MaterialPageRoute(
        //                       builder: (context) => ImagePreview(
        //                         imagePath: file.image!,
        //                       ),
        //                     ),
        //                   );
        //                 },
        //                 child: Image.file(
        //                   File(file.image!),
        //                 ),
        //               ),
        //             )
        //   ],
        // ),
      ],
    );
  }
}
