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
                    height: 85,
                    width: 112,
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
            const SizedBox(width: 15),
           for (int i = 0; i < 3; i++)
  Container(
    padding: EdgeInsets.only(
      left: i > 0 ? 20 : 0,
      top: 14,
    ),
    child: Column(
      children: [
        Container(
          height: 80,
          width: 112,
          child: capturedFiles[i] != null
              ? capturedFiles[i]!.path.endsWith('.mp4')
                  ? GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => VideoPlayerWidget(
                              videoPath: capturedFiles[i]!.path,
                            ),
                          ),
                        );
                      },
                      child: Stack(
                        children: [
                          VideoPlayerWidget(
                            videoPath: capturedFiles[i]!.path,
                          ),
                          Center(
                            child: Icon(
                              Icons.play_arrow,
                              size: 50,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    )
                  : GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ImagePreview(
                              imagePath: capturedFiles[i]!.path,
                            ),
                          ),
                        );
                      },
                      child: Image.file(
                        File(capturedFiles[i]!.path),
                      ),
                    )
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

class ImagePreview extends StatelessWidget {
  final String imagePath;

  const ImagePreview({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Image Preview',
        ),
      ),
      body: Center(
        child: Image.file(
          File(
            imagePath,
          ),
        ),
      ),
    );
  }
}
