import 'dart:io';

import 'package:fabioo/component/dropdown/drop_key1.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';

class Keys extends StatefulWidget {
  BasicInformation? keysList;
  Keys({super.key, this.keysList});

  @override
  State<Keys> createState() => _KeysState();
}

class _KeysState extends State<Keys> {
  String? selectedValue1;
  String? selectedValue2;
  List<File?> selectedImages = List.filled(7, null);
  int selectedImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 0.01 * screenWidth),
                      child: Container(
                        width: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.3 * screenWidth
                            : 0.05 * screenWidth,
                        // width: 250,
                        // height: 50,
                        height: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.1 * screenHeight
                            : 0.05 * screenHeight,

                        child: Dropdown(
                          onItemSelected: (String? value) {
                            setState(() {
                              selectedValue1 = value;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 30,
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 0.03 * screenHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.06 * screenWidth
                            : 0.05 * screenWidth,
                        height: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.07 * screenHeight
                            : 0.05 * screenHeight,
                        // width: 50,
                        // height: 30,
                        // color: Colors.red,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.divider,
                          ),
                          borderRadius: BorderRadius.circular(3),
                          color: AppColors.container,
                        ),
                        child: Center(
                          child: Text(
                            "No",
                            style: TextConstants.subheadingTextStyle1.copyWith(
                              fontSize: 12,
                            ),
                            // style: TextStyle(
                            //   fontSize: 12,
                            //   fontWeight: FontWeight.w400,
                            // ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 25,
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 0.03 * screenHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: AppColors.delete, width: 1.5),
                        ),
                        child: CircleAvatar(
                          backgroundColor: AppColors.container,
                          radius: 0.012 * screenWidth,
                          child: Icon(
                            Icons.horizontal_rule_sharp,
                            size: 0.013 * screenWidth,
                            color: AppColors.delete,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  width: 70,
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 0.04 * screenHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.primary,
                        radius: 0.02 * screenWidth,
                        child: Icon(
                          Icons.add,
                          size: 0.03 * screenWidth,
                          color: AppColors.searchfield,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 0.01 * screenWidth),
                      child: Container(
                        width: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.3 * screenWidth
                            : 0.05 * screenWidth,
                        // width: 250,
                        // height: 50,
                        height: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.1 * screenHeight
                            : 0.05 * screenHeight,
                        child: Dropdown(
                          onItemSelected: (String? value) {
                            setState(() {
                              selectedValue1 = value;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 30,
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 0.03 * screenHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.06 * screenWidth
                            : 0.05 * screenWidth,
                        height: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.07 * screenHeight
                            : 0.05 * screenHeight,
                        // color: Colors.red,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.divider,
                          ),
                          borderRadius: BorderRadius.circular(5),
                          color: AppColors.container,
                        ),
                        child: Center(
                          child: Text(
                            "No",
                            style: TextConstants.subheadingTextStyle1.copyWith(
                              fontSize: 12,
                            ),
                            // style: TextStyle(
                            //   fontSize: 12,
                            //   fontWeight: FontWeight.w400,
                            // ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 25,
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 0.03 * screenHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: AppColors.delete, width: 1.5),
                        ),
                        child:  CircleAvatar(
                          backgroundColor: AppColors.container,
                          radius: 0.012 * screenWidth,
                          child:  Icon(
                            Icons.horizontal_rule_sharp,
                                size: 0.013 * screenWidth,
                            color: AppColors.delete,
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.700 * screenWidth
                    : 0.05 * screenWidth,
                child: const CameraModule(
                  tabName: 'Basics',
                  sideTabName: 'Keys',
                ),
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
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                for (int i = 3; i < 7; i++)
                  Container(
                    height: 85,
                    width: 102,
                    margin: const EdgeInsets.only(right: 15),
                    child: selectedImages[i] != null
                        ? Image.file(selectedImages[i]!)
                        : null,
                  ),
              ],
            ),

            // CameraModule(
            //   selectedImages: selectedImages,
            //   selectedImageIndex: selectedImageIndex,
            //   onImageCaptured: (File? imageFile) {
            //     setState(() {
            //       if (imageFile != null && selectedImageIndex < 7) {
            //         selectedImages[selectedImageIndex] = imageFile;
            //         selectedImageIndex++;
            //       }
            //     });
            //   },
            // ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                for (int i = 3; i < 7; i++)
                  Container(
                    height: 85,
                    width: 102,
                    margin: const EdgeInsets.only(right: 15),
                    child: selectedImages[i] != null
                        ? Image.file(selectedImages[i]!)
                        : null,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
