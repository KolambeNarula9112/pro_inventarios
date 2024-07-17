import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../theme/color.dart';
import '../clean_architecture/core/theme/blue_white.dart';

class CameraModule extends StatefulWidget {
  final List<File?> selectedImages;
  final int selectedImageIndex;
  final Function(File?) onImageCaptured;

  const CameraModule({
    required this.selectedImages,
    required this.selectedImageIndex,
    required this.onImageCaptured,
  });

  @override
  _CameraModuleState createState() => _CameraModuleState();
}

class _CameraModuleState extends State<CameraModule> {
  late CameraController _cameraController;
  late List<CameraDescription> cameras;
  bool isCameraReady = false;

  @override
  void initState() {
    super.initState();
    initializeCamera();
  }

  Future<void> initializeCamera() async {
    cameras = await availableCameras();
    _cameraController = CameraController(cameras[0], ResolutionPreset.medium);

    await _cameraController.initialize();

    if (!mounted) {
      return;
    }

    setState(() {
      isCameraReady = true;
    });
  }

  Future<void> _getImage() async {
    try {
      XFile? pickedFile;

      if (isCameraReady) {
        pickedFile = await _cameraController.takePicture();
      } else {
        pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
      }

      widget.onImageCaptured(File(pickedFile!.path));
    } catch (e) {
      print('Error taking picture: $e');
    }
  }

  @override
  void dispose() {
    _cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            GestureDetector(
              onTap: () {
                _getImage();
              },
              child: Container(
                height: 77,
                width: 105,
                decoration: BoxDecoration(
                  color: Bw.deepBlue,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Image.asset("assets/camera.png"),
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
                margin: const EdgeInsets.only(right: 15),
                child: widget.selectedImages[i] != null
                    ? Image.file(widget.selectedImages[i]!)
                    : null,
              ),
          ],
        ),
      ],
    );
  }
}
