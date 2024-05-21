import 'dart:io';

import 'package:fabioo/component/camera/imagepreview.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:flutter/material.dart';

class ViewGallery extends StatelessWidget {
  final List<String> galleryPaths;

  const ViewGallery({super.key, required this.galleryPaths});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Wrap(
            spacing: 10,
            runSpacing: 20,
            children: galleryPaths.map((path) {
              return SizedBox(
                height: 85,
                width: 112,
                child: path.endsWith('.mp4')?
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => VideoPlayerWidget(
                          videoPath: path,
                        ),
                      ),
                    );
                  },
                  child: Stack(
                    children: [
                      VideoPlayerWidget(
                        videoPath: path,
                        aspectRatio: 112/85,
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
                ):
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ImagePreview(
                          imagePath: path,
                        ),
                      ),
                    );
                  },
                  child: Image.file(
                    File(path),
                  ),
                ),

              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
