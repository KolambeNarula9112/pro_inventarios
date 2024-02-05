import 'dart:io';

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
// import 'dart:io';
// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:image_picker/image_picker.dart';

// import '../../theme/color.dart';

// class Fascade extends StatefulWidget {
//   const Fascade({super.key});

//   @override
//   State<Fascade> createState() => _FascadeState();
// }

// class _FascadeState extends State<Fascade> {
//   TextEditingController textController = TextEditingController();
//   String dynamicText = '';
//   List<File?> selectedImages = List.filled(7, null);
//   int selectedImageIndex = 0;

//   late CameraController _cameraController;
//   late List<CameraDescription> cameras;
//   bool isCameraReady = false;
//   bool isRecording = false;

//   @override
//   void initState() {
//     super.initState();
//     initializeCamera();
//   }

//   Future<void> initializeCamera() async {
//     cameras = await availableCameras();
//     _cameraController = CameraController(cameras[0], ResolutionPreset.medium);

//     await _cameraController.initialize();

//     if (!mounted) {
//       return;
//     }

//     setState(() {
//       isCameraReady = true;
//     });
//   }

//   Future<void> _getImage() async {
//     try {
//       XFile? pickedFile;

//       if (isCameraReady) {
//         pickedFile = await _cameraController.takePicture();
//       } else {
//         pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
//       }

//       setState(() {
//         if (pickedFile != null && selectedImageIndex < 7) {
//           selectedImages[selectedImageIndex] = File(pickedFile.path);
//           selectedImageIndex++;
//         }
//       });
//     } catch (e) {
//       print('Error taking picture: $e');
//     }
//   }
  

//   @override
//   void dispose() {
//     _cameraController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 Container(
//                   width: 477,
//                   height: 25,
//                   //color: Colors.red,
//                   child: const Text(
//                     "Description",
//                     style: TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.text,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Container(
//                   width: 477,
//                   height: 73,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(
//                       5,
//                     ),
//                     border: Border.all(
//                       color: AppColors.divider,
//                     ),
//                   ),
//                   child: TextField(
//                     maxLines: 4,
//                     minLines: 3,
//                     decoration: InputDecoration(
//                       hintText: 'Write Your Text',
//                       hintStyle: TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w400,
//                         color: AppColors.text.withOpacity(
//                           0.3,
//                         ),
//                       ),
//                       border: InputBorder.none,
//                       contentPadding: const EdgeInsets.only(
//                         left: 10,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(
//               height: 5,
//             ),
//             Row(
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         _getImage();
//                       },
//                       child: Container(
//                         height: 101,
//                         width: 105,
//                         color: AppColors.imagebox,
//                         child: Image.asset(
//                           "assets/camera.png",
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(
//                   width: 5,
//                 ),
//                 Row(
//                   children: [
//                     for (int i = 0; i < 3; i++)
//                       Container(
//                         height: 101,
//                         width: 105,
//                         margin: const EdgeInsets.only(right: 15),
//                         child: selectedImages[i] != null
//                             ? Image.file(selectedImages[i]!)
//                             : null,
//                       ),
//                   ],
//                 ),
//               ],
//             ),
//             const SizedBox(
//               height: 10,
//             ),
//             Row(
//               children: [
//                 for (int i = 3; i < 7; i++)
//                   Container(
//                     height: 85,
//                     width: 102,
//                     margin: const EdgeInsets.only(right: 15),
//                     child: selectedImages[i] != null
//                         ? Image.file(selectedImages[i]!)
//                         : null,
//                   ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
