
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ImagePreview extends StatelessWidget {
  final String imagePath;

  const ImagePreview({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // title: const Text(
        //   'Image Preview',
        // ),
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