import 'dart:io';

import 'package:fabioo/component/dropdown/drop_key1.dart';
import 'package:fabioo/component/camera/camera_modeule.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

class Keys extends StatefulWidget {
  const Keys({super.key});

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
                     padding: const EdgeInsets.only(left: 15),
                      child: Container(
                        width: 250,
                        height: 50,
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
                  padding: const EdgeInsets.only(bottom: 17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: 50,
                        height: 30,
                        // color: Colors.red,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.divider,
                          ),
                          borderRadius: BorderRadius.circular(3),
                          color: AppColors.container,
                        ),
                        child: const Center(
                          child: Text(
                            "No",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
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
                  padding: const EdgeInsets.only(bottom: 17),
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
                        child: const CircleAvatar(
                          backgroundColor: AppColors.container,
                          radius: 10,
                          child: Icon(
                            Icons.horizontal_rule_sharp,
                            size: 10,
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
                const Padding(
                  padding: EdgeInsets.only(bottom: 17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.primary,
                        radius: 15,
                        child: Icon(
                          Icons.add,
                          size: 22,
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
                     padding: const EdgeInsets.only(left: 15),
                      child: Container(
                        width: 250,
                        height: 50,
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
                  padding: const EdgeInsets.only(bottom: 17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: 50,
                        height: 30,
                        // color: Colors.red,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.divider,
                          ),
                          borderRadius: BorderRadius.circular(5),
                          color: AppColors.container,
                        ),
                        child: const Center(
                          child: Text(
                            "No",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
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
                  padding: const EdgeInsets.only(bottom: 17),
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
                        child: const CircleAvatar(
                          backgroundColor: AppColors.container,
                          radius: 10,
                          child: Icon(
                            Icons.horizontal_rule_sharp,
                            size: 10,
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
             child: CameraModule(),
              // child: CameraModule(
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
            ),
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
