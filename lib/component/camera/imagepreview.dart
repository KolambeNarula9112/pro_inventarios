import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../clean_architecture/core/utils/ss.dart';

class ImagePreview extends StatelessWidget {
  final String imagePath;

  const ImagePreview({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    Ss size = Ss(context);
    return Scaffold(
      //appBar: AppBar(
      // title: const Text(
      //   'Image Preview',
      // ),
      //),
      body: Padding(
        padding: EdgeInsets.only(top: size.height! * 0.08),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: size.width! * 0.1),
            InkWell(
              onTap: () => Get.back(),
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.arrow_back),
              ),
            ), //SizedBox(width: size.height! / 4
            Expanded(
              child: Image.file(
                fit: BoxFit.fitHeight,
                File(
                  imagePath,
                ),
              ),
            ),
            SizedBox(width: 40),
            SizedBox(width: size.width! * 0.1),
          ],
        ),
      ),
    );
  }
}
