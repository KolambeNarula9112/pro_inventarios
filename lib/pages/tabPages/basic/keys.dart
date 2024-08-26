import 'dart:io';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';
import '../../../clean_architecture/core/utils/debugger.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';
import '../../../utility/constants.dart';

class Keys extends StatefulWidget {
  BasicInformation? keysList;
  Keys({super.key, this.keysList});

  @override
  State<Keys> createState() => _KeysState();
}

class _KeysState extends State<Keys> {
  TextEditingController descriptionController = TextEditingController();
  String? selectedValue1;
  String? selectedValue2;
  List<File?> selectedImages = List.filled(7, null);
  int selectedImageIndex = 0;
  BasicInformation basicInformation = BasicInformation();
  bool found = false;

  @override
  void initState() {
    super.initState();
    debugPrint(
        'changeData: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
    if (Constants.inspection.basicInformation != null) {
      for (BasicInformation ele
          in (Constants.inspection.basicInformation ?? [])) {
        if (ele.metertype == 'Keys') {
          descriptionController.text = ele.description ?? '';
          basicInformation = ele;
          found = true;
          break;
        }
      }
    }
    if (!found) {
      basicInformation.metertype = 'Keys';
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: 0.01 * screenWidth,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.3 * screenWidth
                        : 0.05 * screenWidth,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.06 * screenHeight
                        : 0.05 * screenHeight,
                    child: const Text(
                      "Description",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          3,
                        ),
                        border: Border.all(
                          color: AppColors.divider,
                        ),
                      ),
                      child: TextFormField(
                        onTap: () {
                          fullScreenKeyboard(context, descriptionController.text,
                              (text) {
                            descriptionController.text = text;
                            basicInformation.description = text;
                    
                            //Constants.inspection.basicInformation ?? [];
                            bool found = false;
                            for (BasicInformation item
                                in Constants.inspection.basicInformation ?? []) {
                              if (item.metertype == 'Keys') {
                                item.description = text;
                                found = true;
                              }
                            }
                            if (!found) {
                              Constants.inspection.basicInformation
                                  ?.add(basicInformation);
                            }
                            //Constants.inspection.basicInformation = null;
                            Constants.myLocalDB.put(Constants.currentInspectionId,
                                (Constants.inspection.toJson()));
                            Debug("keys_desc", [
                              Constants.currentInspectionId,
                              found,
                              Constants.inspection.toJson()
                            ]);
                            //Debug("init_inspection", Inspection().toJson());
                            Debug.info(
                                '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                          });
                        },
                        showCursor: true,
                        readOnly: true,
                        keyboardType: TextInputType.multiline,
                        maxLines: 4,
                        minLines: 3,
                        controller: descriptionController,
                        onChanged: (s) {},
                        decoration: InputDecoration(
                          hintText: 'Write Your Text'.trr,
                          hintStyle: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: AppColors.text.withOpacity(
                              0.3,
                            ),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.only(
                            left: 0.01 * screenWidth,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: SizedBox(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.700 * screenWidth
                    : 0.05 * screenWidth,
                child: const SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child:  CameraModule(
                  tabName: 'Basics',
                  sideTabName: 'Keys',
                ),),
              ),
            ),

            // Padding(
            //   padding:  EdgeInsets.only(left: 0.01 * screenWidth),
            //   child: CameraModule(),
            //   // child: CameraModule(
            //   //   selectedImages: selectedImages,
            //   //   selectedImageIndex: selectedImageIndex,
            //   //   onImageCaptured: (File? imageFile) {
            //   //     setState(() {
            //   //       if (imageFile != null && selectedImageIndex < 7) {
            //   //         selectedImages[selectedImageIndex] = imageFile;
            //   //         selectedImageIndex++;
            //   //       }
            //   //     });
            //   //   },
            //   // ),
            // ),
            // const SizedBox(
            //   height: 10,
            // ),
            // Row(
            //   children: [
            //     for (int i = 3; i < 7; i++)
            //       Container(
            //         height: 85,
            //         width: 102,
            //         margin: const EdgeInsets.only(right: 15),
            //         child: selectedImages[i] != null
            //             ? Image.file(selectedImages[i]!)
            //             : null,
            //       ),
            //   ],
            // ),
            //
            // // CameraModule(
            // //   selectedImages: selectedImages,
            // //   selectedImageIndex: selectedImageIndex,
            // //   onImageCaptured: (File? imageFile) {
            // //     setState(() {
            // //       if (imageFile != null && selectedImageIndex < 7) {
            // //         selectedImages[selectedImageIndex] = imageFile;
            // //         selectedImageIndex++;
            // //       }
            // //     });
            // //   },
            // // ),
            // const SizedBox(
            //   height: 10,
            // ),
            // Row(
            //   children: [
            //     for (int i = 3; i < 7; i++)
            //       Container(
            //         height: 85,
            //         width: 102,
            //         margin: const EdgeInsets.only(right: 15),
            //         child: selectedImages[i] != null
            //             ? Image.file(selectedImages[i]!)
            //             : null,
            //       ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
