import 'dart:io';

import 'package:fabioo/model/inspections_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:flutter/material.dart';

import '../../../component/camera/camera_modeule.dart';

class LetterBox extends StatefulWidget {
  final Basicinformation letterBoxList;
  const LetterBox({super.key, required this.letterBoxList});

  @override
  State<LetterBox> createState() => _LetterBoxState();
}

class _LetterBoxState extends State<LetterBox> {
 TextEditingController textController = TextEditingController();
  String dynamicText = '';
  List<File?> selectedImages = List.filled(7, null);
  int selectedImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
            padding: const EdgeInsets.only(left: 15),
              child: Row(
                children: [
                  Container(
                    width: 477,
                    height: 25,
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
            padding: const EdgeInsets.only(left: 15),
              child: Row(
                children: [
                  Container(
                    width: 477,
                    height: 73,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        3 ,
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
                        hintStyle: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: AppColors.text.withOpacity(
                            0.3,
                          ),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.only(
                          left: 10,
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