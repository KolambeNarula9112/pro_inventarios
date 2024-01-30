import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';

import '../../theme/color.dart';

class Fascade extends StatefulWidget {
  const Fascade({super.key});

  @override
  State<Fascade> createState() => _FascadeState();
}

class _FascadeState extends State<Fascade> {
  TextEditingController textController = TextEditingController();
  String dynamicText = '';
  List<File?> selectedImages =
      List.filled(5, null); // Maintain a list of selected images
  int selectedImageIndex = 0; // Index of the next available container

  Future<void> _getImage() async {
    try {
      final pickedFile =
          await ImagePicker().pickImage(source: ImageSource.camera);

      setState(() {
        if (pickedFile != null && selectedImageIndex < 5) {
          selectedImages[selectedImageIndex] = File(pickedFile.path);
          selectedImageIndex++; // Move to the next container
        }
      });
    } catch (e) {
      print('Error  image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 477,
                  height: 25,
                  //color: Colors.red,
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
            Row(
              children: [
                Container(
                  width: 477,
                  height: 73,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      5,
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
            const SizedBox(
              height: 5,
            ),
            Row(
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        _getImage();
                      },
                      child: Container(
                        height: 101,
                        width: 105,
                        color: AppColors.imagebox,
                        child: Image.asset(
                          "assets/camera.png",
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 5,
                ),
                Row(
                  children: [
                    for (int i = 0; i < 3; i++)
                      Container(
                         height: 101,
                        width: 105,
                        //color: Colors.red,
                        margin: const EdgeInsets.only(right: 15),
                        child: selectedImages[i] != null
                            ? Image.file(selectedImages[i]!)
                            : null,
                      ),
                    const SizedBox(width: 15),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                for (int i = 0; i < 4; i++)
                  Container(
                    height: 85,
                    width: 102,
                  
                    margin: const EdgeInsets.only(right: 15),
                    child: selectedImages[i] != null
                        ? Image.file(selectedImages[i]!)
                        : null,
                  ),
                const SizedBox(width: 15),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
