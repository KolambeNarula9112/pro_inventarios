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
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../clean_architecture/core/theme/blue_white.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';
import '../../../clean_architecture/features/dependency/common.dart';

int gridSize = 4;

class AddNonConformities extends StatefulWidget {
  final String? description;
  final int dependencyCurrentIndex, areaCurrentIndex;
  final PhotosModel? nonConfPhoto1;
  final PhotosModel? nonConfPhoto2;

  const AddNonConformities(
      {super.key,
      this.description,
      this.dependencyCurrentIndex = -1,
      this.areaCurrentIndex = -1,
      this.nonConfPhoto1,
      this.nonConfPhoto2});

  @override
  State<AddNonConformities> createState() => _AddNonConformitiesState();
}

class _AddNonConformitiesState extends State<AddNonConformities> {
  List<PhotosModel> capturedFilesForLocalDB = [];
  List<PhotosModel>? depOrAreaPhoto = [];
  List<bool> photoStatus = [];
  NonConformities? nonConformities = NonConformities();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController costController = TextEditingController();
  String errorMessage = "";

  @override
  void initState() {
    super.initState();
    Debug("noconf_parent", widget.nonConfPhoto1?.toJson());
    if (widget.nonConfPhoto2 != null) {
      nonConformities?.type = 'Owner Responsible';
      capturedFilesForLocalDB = [widget.nonConfPhoto2!];
    }
    descriptionController.text = widget.description ?? '';
    nonConformities?.description = widget.description;

    depOrAreaPhoto = widget.areaCurrentIndex == -1
        ? Constants.inspection.dependencies![widget.dependencyCurrentIndex]
            .dependenciesPhotos
        : Constants.inspection.dependencies![widget.dependencyCurrentIndex]
            .areas![widget.areaCurrentIndex].areasPhotos;
    (depOrAreaPhoto ?? []).map((e) {
      photoStatus.add(false);
    }).toList();
  }

  callback(capturedFiles) {
    Debug("captured_files", capturedFiles);
    setState(() {
      capturedFilesForLocalDB = capturedFiles;
    });
  }

  @override
  Widget build(BuildContext context) {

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
                'Description'.trr,
                style: TextConstants.headingTextStyle1.copyWith(
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                showCursor: true,
                readOnly: true,
                controller: descriptionController,
                onTap: () {
                  fullScreenKeyboard(context, descriptionController.text,
                      (text) {
                    descriptionController.text = text;
                    nonConformities?.description = text;
                  });
                },
                cursorColor: Colors.black,
                keyboardType: TextInputType.multiline,
                maxLines: 4,
                minLines: 1,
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
              Column(
                children: [
                  for (int i = 0, l = 0;
                      i < (depOrAreaPhoto ?? []).length;
                      i += gridSize, l++)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (int j = 0, indexPhoto = 0;
                            j < gridSize;
                            j++, indexPhoto = i + j)
                          if (indexPhoto < (depOrAreaPhoto ?? []).length)
                            Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: SizedBox(
                                height: 84,
                                width: 480 / gridSize - 20,
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ImagePreview(
                                          imagePath: depOrAreaPhoto![indexPhoto]
                                              .image!,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Stack(
                                    children: [
                                      Image.file(
                                        fit: BoxFit.contain,
                                        File(
                                            depOrAreaPhoto![indexPhoto].image!),
                                      ),
                                      Positioned(
                                        top: 0,
                                        right: 0,
                                        child: InkWell(
                                          onTap: () => setState(() {
                                            photoStatus[indexPhoto] =
                                                !photoStatus[indexPhoto];
                                          }),
                                          child: photoStatus[indexPhoto]
                                              ? const Icon(
                                                  //Icons.circle_outlined,
                                                  Icons.check_circle_outline,
                                                  size: 17,
                                                  //color: Bw.pureWhite,
                                                  color: Colors.greenAccent,
                                                )
                                              : const Icon(
                                                  Icons.circle_outlined,
                                                  size: 17,
                                                  color: Bw.pureWhite,
                                                ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        if (l ==
                            (((depOrAreaPhoto ?? []).length) / gridSize)
                                    .ceil() -
                                1)
                          for (int k = 0;
                              k <
                                  gridSize *
                                          (((depOrAreaPhoto ?? []).length) /
                                                  gridSize)
                                              .ceil() -
                                      (((depOrAreaPhoto ?? []).length));
                              k++)

                            // for(int l = 0;l< widget.gridSize - ((capturedPhotoFiles.length + 1)% widget.gridSize);l++)
                            Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: SizedBox(
                                  height: 73, width: 480 / gridSize - 20),
                            )
                      ],
                    )
                ],
              ),
              //Text((((depOrAreaPhoto ?? []).length) / 5).ceil().toString()),

              // Wrap(
              //     spacing: 10,
              //     runSpacing: 15,
              //     children: (depOrAreaPhoto ?? []).map((e) {
              //       int i = depOrAreaPhoto!.indexOf(e);
              //       return
              //
              //         SizedBox(
              //         height: 73,
              //         width: 97,
              //         child: GestureDetector(
              //           onTap: () {
              //             Navigator.push(
              //               context,
              //               MaterialPageRoute(
              //                 builder: (context) => ImagePreview(
              //                   imagePath: e.image!,
              //                 ),
              //               ),
              //             );
              //           },
              //           child: Stack(
              //             children: [
              //               Image.file(
              //                 File(e.image!),
              //               ),
              //               Positioned(
              //                 top: 0,
              //                 right: 0,
              //                 child: InkWell(
              //                   onTap: () => setState(() {
              //                     photoStatus[i] = !photoStatus[i];
              //                   }),
              //                   child: photoStatus[i]
              //                       ? const Icon(
              //                           //Icons.circle_outlined,
              //                           Icons.check_circle_outline,
              //                           size: 17,
              //                           //color: Bw.pureWhite,
              //                           color: Colors.greenAccent,
              //                         )
              //                       : const Icon(
              //                           Icons.circle_outlined,
              //                           size: 17,
              //                           color: Bw.pureWhite,
              //                         ),
              //                 ),
              //               )
              //             ],
              //           ),
              //         ),
              //       );
              //
              //     }).toList()),

              const SizedBox(height: 10),
              if (widget.nonConfPhoto2 != null)
                Image.file(
                  File(widget.nonConfPhoto2!.image!),
                  width: 100,
                  height: 100,
                )
              else
                CameraModule2(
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
                showCursor: true,
                readOnly: true,
                controller: costController,
                onTap: () {
                  fullScreenKeyboard(context, costController.text, (text) {
                    costController.text = text;
                  });
                },
                cursorColor: Colors.black,
                minLines: 1,
                maxLines: 4,
                onChanged: (val) {
                  nonConformities?.cost = int.tryParse(val) ?? 0;
                },
                decoration: InputDecoration(
                  hintText: 'Cost'.trr,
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
            if (descriptionController.text.trim().isEmpty) {
              setState(() {
                errorMessage = "Description cannot be empty".trr;
              });
              return;
            }
            nonConformities?.dependenciesConformitiesPhotos ??= [];
            if (capturedFilesForLocalDB.isNotEmpty) {
              if (widget.nonConfPhoto1 != null) {
                capturedFilesForLocalDB.map((e) {
                  nonConformities?.dependenciesConformitiesPhotos!.add(
                      PhotosModel(
                          image: e.image,
                          dateTime: e.dateTime,
                          referenceImage: widget.nonConfPhoto1!.image,
                          referenceImageId: widget.nonConfPhoto1!.id,
                          referenceImageDateTime:
                              widget.nonConfPhoto1!.dateTime));
                }).toList();
              } else {
                capturedFilesForLocalDB.map((e) {
                  nonConformities?.dependenciesConformitiesPhotos!
                      .add(PhotosModel(image: e.image, dateTime: e.dateTime));
                }).toList();
              }

              // nonConformities?.dependenciesConformitiesPhotos =
              //     capturedFilesForLocalDB;
            }

            (depOrAreaPhoto ?? []).map((e) {
              int i = depOrAreaPhoto!.indexOf(e);
              if (photoStatus[i]) {
                nonConformities?.dependenciesConformitiesPhotos!
                    .add(PhotosModel(image: e.image, dateTime: e.dateTime));
              }
            }).toList();

            nonConformities?.resolved = false;
            nonConformities?.checkout =
                widget.nonConfPhoto2 != null ? true : false;

            // if (widget.nonConfPhoto1 != null &&
            //     widget.nonConfPhoto1!.id != null) {
            //   widget.nonConfPhoto2!.referenceImageId = widget.nonConfPhoto1!.id;
            // }
            // if (widget.nonConfPhoto1 != null &&
            //     widget.nonConfPhoto1!.image != null) {
            //   widget.nonConfPhoto2!.referenceImage =
            //       widget.nonConfPhoto1!.image;
            // }
            // if (widget.nonConfPhoto1 != null &&
            //     widget.nonConfPhoto1!.dateTime != null) {
            //   widget.nonConfPhoto1!.referenceImageDateTime =
            //       widget.nonConfPhoto1!.dateTime;
            // }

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
            if (widget.areaCurrentIndex == -1) {
              if (nonConformities?.description != null ||
                  nonConformities?.dependenciesConformitiesPhotos != null) {
                Constants
                    .inspection
                    .dependencies?[widget.dependencyCurrentIndex]
                    .nonConformities ??= [];
                Constants
                    .inspection
                    .dependencies?[widget.dependencyCurrentIndex]
                    .nonConformities!
                    .add(nonConformities!);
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
                Constants
                    .inspection
                    .dependencies?[widget.dependencyCurrentIndex]
                    .areas?[widget.areaCurrentIndex]
                    .nonConformities!
                    .add(nonConformities!);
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
  final Function callback;

  const CameraModule2({super.key, required this.callback});

  @override
  State<CameraModule2> createState() => _CameraModule2State();
}

class _CameraModule2State extends State<CameraModule2> {
  List<PhotosModel> capturedPhotoFiles = [];
  List<PhotosModel> capturedFilesForLocalDB = [];
  double thumbWidth = (480 / 4) - 20;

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
              buildMediaWidget(i, capturedPhotoFiles[i],context),
            for (int i = 0; i < gridSize - 1 - capturedPhotoFiles.length; i++)
              SizedBox(height: 73, width: thumbWidth)
          ],
        ),
        for (int i = gridSize - 1, k = 0;
            i < capturedPhotoFiles.length;
            i += gridSize, k++)
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            for (int j = i;
                j < min(i + gridSize, capturedPhotoFiles.length);
                j++)
              buildMediaWidget(j, capturedPhotoFiles[i],context)
          ]),
        // Text(
        //   "Photos".trr,
        //   style: const TextStyle(
        //     fontSize: 12,
        //     fontWeight: FontWeight.w600,
        //     color: Colors.black,
        //   ),
        // ),
        //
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
        //                     //capturedPhotoFiles.add(capturedImage);
        //                     PhotosModel capturedPhoto = PhotosModel(
        //                         image: capturedImage.path,
        //                         dateTime: DateTime.now());
        //                     capturedPhotoFiles.add(capturedPhoto);
        //                     capturedFilesForLocalDB.add(capturedPhoto);
        //                   }
        //                   // Add the captured video file
        //                   if (capturedVideo != null) {
        //                     //capturedFiles.add(capturedVideo);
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
        //         height: 73,
        //         width: 97,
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

  // _buildMediaWidget(int i, PhotosModel file) {
  //   double thumbWidth = (480 / 4) - 20;
  //   return file.image!.endsWith('.mp4')
  //       ? Column(children: [
  //           const Text(""),
  //           Stack(children: [
  //             Padding(
  //                 padding: const EdgeInsets.only(top: 8.0, right: 8.0),
  //                 child: SizedBox(
  //                   height: 85,
  //                   width: thumbWidth,
  //                   child: GestureDetector(
  //                     onTap: () {
  //                       Navigator.push(
  //                         context,
  //                         MaterialPageRoute(
  //                           builder: (context) => VideoPlayerWidget(
  //                             videoPath: file.image!,
  //                           ),
  //                         ),
  //                       );
  //                     },
  //                     child: Stack(
  //                       children: [
  //                         VideoPlayerWidget(
  //                           videoPath: file.image!,
  //                           aspectRatio: thumbWidth / 85,
  //                         ),
  //                         const Center(
  //                           child: Icon(
  //                             Icons.play_arrow,
  //                             size: 50,
  //                             color: Colors.white,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ))
  //           ])
  //         ])
  //       : Column(children: [
  //           const Text(""),
  //           Stack(children: [
  //             Padding(
  //                 padding: const EdgeInsets.only(top: 8.0, right: 8.0),
  //                 child: SizedBox(
  //                   height: 85,
  //                   width: thumbWidth,
  //                   child: GestureDetector(
  //                     onTap: () {
  //                       Navigator.push(
  //                         context,
  //                         MaterialPageRoute(
  //                           builder: (context) => ImagePreview(
  //                             imagePath: file.image!,
  //                           ),
  //                         ),
  //                       );
  //                     },
  //                     child: Image.file(
  //                       fit: BoxFit.fill,
  //                       File(file.image!),
  //                     ),
  //                   ),
  //                 ))
  //           ])
  //         ]);
  // }


}
