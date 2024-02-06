import 'dart:io';

import 'package:camera/camera.dart';
import 'package:fabioo/component/camera/camera.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../theme/color.dart';

class CameraModule extends StatefulWidget {
  @override
  _CameraModuleState createState() => _CameraModuleState();
}

class _CameraModuleState extends State<CameraModule> {
  List<XFile?> capturedFiles = List.filled(7, null);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () async {
                XFile? imageFile;
                XFile? videoFile;
                XFile? file = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CameraPage(
                      onCapture: (XFile? capturedImage, XFile? capturedVideo) {
                        setState(() {
                          imageFile = capturedImage;
                          videoFile = capturedVideo;
                        });

                        // Check if a file was captured and update the UI accordingly
                        if (imageFile != null || videoFile != null) {
                          setState(
                            () {
                              // Use the first available slot for image
                              int imageIndex = capturedFiles
                                  .indexWhere((element) => element == null);
                              if (imageIndex != -1) {
                                capturedFiles[imageIndex] = imageFile;
                              }

                              // Use the next slot for video
                              int videoIndex = capturedFiles
                                  .indexWhere((element) => element == null);
                              if (videoIndex != -1) {
                                capturedFiles[videoIndex] = videoFile;
                              }
                            },
                          );
                        }
                      },
                    ),
                  ),
                );
              },
             child: Column(
                    //mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Photos",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      Container(
                        height: 101,
                        width: 105,
                        decoration: BoxDecoration(
                          color: AppColors.imagebox,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Image.asset(
                          "assets/camera.png",
                        ),
                      ),
                    ],
                  ),
                ),
              
            const SizedBox(width: 10),
            for (int i = 0; i < 3; i++)
              Container(
                padding: EdgeInsets.only(
                  left: i > 0 ? 10 : 0,
                ), // Add left padding for spacing between containers
                child: Column(
                  children: [
                    Container(
                      height: 100,
                      width: 102,
                      child: capturedFiles[i] != null
                          ? (capturedFiles[i]!.path.endsWith('.mp4')
                              ? VideoPlayerWidget(
                                  videoPath: capturedFiles[i]!.path)
                              : Image.file(File(capturedFiles[i]!.path)))
                          : Container(),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            for (int i = 3; i < capturedFiles.length; i++)
              Container(
                padding: EdgeInsets.only(
                  left: i > 3 ? 10 : 0,
                ), // Add left padding for spacing between containers
                child: Column(
                  children: [
                    Container(
                      height: 100,
                      width: 102,
                      child: capturedFiles[i] != null
                          ? (capturedFiles[i]!.path.endsWith('.mp4')
                              ? VideoPlayerWidget(
                                  videoPath: capturedFiles[i]!.path)
                              : Image.file(File(capturedFiles[i]!.path)))
                          : Container(),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
















// class CameraModule extends StatefulWidget {
//   final List<File?> selectedImages;
//   final int selectedImageIndex;
//   final Function(File?) onImageCaptured;

//   const CameraModule({
//     required this.selectedImages,
//     required this.selectedImageIndex,
//     required this.onImageCaptured,
//   });

//   @override
//   _CameraModuleState createState() => _CameraModuleState();
// }

// class _CameraModuleState extends State<CameraModule> {
//   late CameraController _cameraController;
//   late List<CameraDescription> cameras;
//   bool isCameraReady = false;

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

//       widget.onImageCaptured(File(pickedFile!.path));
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
//     return Row(
//       children: [
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 _getImage();
//               },
//               child: Container(
//                 height: 101,
//                 width: 105,
//                 decoration: BoxDecoration(
//                     color: AppColors.imagebox,
//                     borderRadius: BorderRadius.circular(3)),
//                 child: Image.asset(
//                   "assets/camera.png",
//                 ),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(
//           width: 5,
//         ),
//         Row(
//           children: [
//             for (int i = 0; i < 3; i++)
//               Container(
//                 height: 101,
//                 width: 105,
//                 margin: const EdgeInsets.only(right: 15),
//                 child: widget.selectedImages[i] != null
//                     ? Image.file(widget.selectedImages[i]!)
//                     : null,
//               ),
//           ],
//         ),
//       ],
//     );
//   }
// }
