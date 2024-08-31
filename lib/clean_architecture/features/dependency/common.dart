import 'dart:io';
import 'package:flutter/material.dart';
import '../../../component/camera/imagepreview.dart';
import '../../../component/camera/videoplayback.dart';
import '../../../model/photos_model.dart';

buildMediaWidget(int i, PhotosModel file,BuildContext context) {
  double thumbWidth = (480 / 4) - 20;
  return file.image!.endsWith('.mp4')
      ? Column(children: [
    const Text(""),
    Stack(children: [
      Padding(
          padding: const EdgeInsets.only(top: 8.0, right: 8.0),
          child: SizedBox(
            height: 85,
            width: thumbWidth,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VideoPlayerWidget(
                      videoPath: file.image!,
                    ),
                  ),
                );
              },
              child: Stack(
                children: [
                  VideoPlayerWidget(
                    videoPath: file.image!,
                    aspectRatio: thumbWidth / 85,
                  ),
                  const Center(
                    child: Icon(
                      Icons.play_arrow,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ))
    ])
  ])
      : Column(children: [
    const Text(""),
    Stack(children: [
      Padding(
          padding: const EdgeInsets.only(top: 8.0, right: 8.0),
          child: SizedBox(
            height: 85,
            width: thumbWidth,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ImagePreview(
                      imagePath: file.image!,
                    ),
                  ),
                );
              },
              child: Image.file(
                fit: BoxFit.fill,
                File(file.image!),
              ),
            ),
          ))
    ])
  ]);
}