import 'dart:io';

import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';

import '../../../component/camera/camera_modeule.dart';
import '../../../theme/color.dart';

class Fascade extends StatefulWidget {
  const Fascade({super.key});

  @override
  State<Fascade> createState() => _FascadeState();
}

class _FascadeState extends State<Fascade> {
  TextEditingController textController = TextEditingController();
  String dynamicText = '';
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
            Padding(
              padding: EdgeInsets.only(
                left: 0.01 * screenWidth,
              ),
              child: Row(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.3 * screenWidth
                        : 0.05 * screenWidth,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.06 * screenHeight
                        : 0.05 * screenHeight,
                    child: Text(
                      "Description",
                      style: TextConstants.subheadingTextStyle3.copyWith(
                        fontSize: 12,
                      ),
                      // style: TextStyle(
                      //   fontSize: 12,
                      //   fontWeight: FontWeight.w600,
                      //   color: AppColors.text,
                      // ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: Row(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.59 * screenWidth
                        : 0.05 * screenWidth,
                    height: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.15 * screenHeight
                        : 0.05 * screenHeight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        3,
                      ),
                      border: Border.all(
                        color: AppColors.divider,
                      ),
                    ),
                    child: TextField(
                      maxLines: 4,
                      minLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Write Your Text',
                        hintStyle: TextConstants.subheadingTextStyle1.copyWith(
                          fontSize: 10,
                          color: AppColors.text.withOpacity(
                            0.3,
                          ),
                        ),
                        // hintStyle: TextStyle(
                        //   fontSize: 10,
                        //   fontWeight: FontWeight.w400,
                        // color: AppColors.text.withOpacity(
                        //   0.3,
                        // ),
                        // ),
                        border: InputBorder.none,
                        contentPadding:  EdgeInsets.only(
                          left: 0.01 *screenWidth,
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
              padding:  EdgeInsets.only(left: 0.01 * screenWidth),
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
