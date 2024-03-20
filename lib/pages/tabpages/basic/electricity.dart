import 'dart:io';

import 'package:fabioo/model/inspections_model.dart';
import 'package:flutter/material.dart';

import '../../../component/camera/camera_modeule.dart';
import '../../../theme/color.dart';

class Electricity extends StatefulWidget {
  Basicinformation? electricityList;
  Electricity({super.key, this.electricityList});


  @override
  State<Electricity> createState() => _ElectricityState();
}

class _ElectricityState extends State<Electricity> {
  final electricityFormKey = GlobalKey<FormState>();
  TextEditingController reading1Controller = TextEditingController();
  TextEditingController reading2Controller = TextEditingController();
  TextEditingController descriptionsController = TextEditingController();


  List<File?> selectedImages = List.filled(7, null);
  int selectedImageIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: 15,
                      ),
                      child: Text(
                        "Reading 1",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 200,
                ),
                Column(
                  children: [
                    Text(
                      "Reading 2",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 15,
                      ),
                      child: Container(
                        width: 200,
                        height: 30,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            3,
                          ),
                          border: Border.all(
                            color: AppColors.divider,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Write Reading',
                              hintStyle: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text.withOpacity(
                                  0.3,
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 40,
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 15,
                      ),
                      child: Container(
                        width: 200,
                        height: 30,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                          3,
                          ),
                          border: Border.all(
                            color: AppColors.divider,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Write Reading',
                              hintStyle: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text.withOpacity(
                                  0.3,
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15, top: 7),
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.divider,
                            width: 1.5,
                          ),
                        ),
                        child: const CircleAvatar(
                          backgroundColor: AppColors.container,
                          radius: 5,
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 5,
                        top: 6,
                      ),
                      child: Text(
                        "I was not able to access the equipment",
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w400,
                          color: AppColors.text.withOpacity(
                            0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 15,
                      ),
                      child: Container(
                        width: 455,
                        height: 36,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            3,
                          ),
                          border: Border.all(
                            color: AppColors.divider,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 5,
                            bottom: 3,
                          ),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Observation',
                              hintStyle: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text.withOpacity(
                                  0.3,
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 10,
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
          ],
        ),
      ),
    );
  }
}
