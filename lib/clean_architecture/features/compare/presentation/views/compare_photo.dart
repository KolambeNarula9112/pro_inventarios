import 'dart:io';

import 'package:fabioo/clean_architecture/core/utils/ss.dart';
import 'package:fabioo/model/photos_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:before_after/before_after.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:native_exif/native_exif.dart';
import '../../../../../theme/color.dart';
import '../../../../../widgets/dependencies/areas/add_non_conformities.dart';
import '../../../../core/utils/debugger.dart';

class ComparePhoto extends StatefulWidget {
  final int dependencyCurrentIndex, areaCurrentIndex;
  final PhotosModel firstPhoto;
  final PhotosModel secondPhoto;

  const ComparePhoto(
      {super.key,
      required this.firstPhoto,
      required this.secondPhoto,
      required this.dependencyCurrentIndex,
      required this.areaCurrentIndex});

  @override
  State<StatefulWidget> createState() => _ComparePhoto();
}

class _ComparePhoto extends State<ComparePhoto> {
  var value = 0.5;
  //String photoDate = "";
  // @override
  // void initState() {
  //   Exif.fromPath(widget.firstPhoto.image!)
  //       .then((exif) => exif.getOriginalDate().then((value) => setState(() {
  //             photoDate = DateFormat("dd/MM/yyyy").format(value!);
  //           })));
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    Ss s = Ss(context);
    final compareScreenHeight = s.height;
    final compareScreenWidth = s.width;
    return Scaffold(
      backgroundColor: Colors.grey[300],
      // appBar: AppBar(
      //   backgroundColor: AppColors.primary,
      //   title: const Text(''),
      //   centerTitle: true,
      //   actions: [
      //     InkWell(
      //       onTap: () {
      //         // open non conformity modal
      //         // on save navigate back to dependency
      //         // navigate two step back
      //         showDialog(
      //             context: context,
      //             builder: (context) {
      //               return AddNonConformities(
      //                 dependencyCurrentIndex: widget.dependencyCurrentIndex,
      //                 areaCurrentIndex: widget.areaCurrentIndex,
      //                 nonConfPhoto: widget.secondPhotoPath,
      //               );
      //             }).whenComplete(() {
      //           setState(() {});
      //           Navigator.of(context).pop();
      //           Navigator.of(context).pop();
      //         });
      //       },
      //       child: const Icon(
      //         Icons.check,
      //         color: Colors.green,
      //       ),
      //     ),
      //     const SizedBox(
      //       width: 20,
      //     ),
      //   ],
      // ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Stack(
                children: [
                  Container(
                    width: compareScreenWidth,
                    height: compareScreenHeight,
                    color: const Color(0xff232323),
                    child: BeforeAfter(
                      width: compareScreenWidth,
                      height: compareScreenHeight,
                      value: value,
                      before: Image.file(File(widget.firstPhoto.image!),
                          width: compareScreenWidth,
                          height: compareScreenHeight,
                          fit: BoxFit.contain),
                      // Image.asset(
                      //   'assets/after.jpg',
                      // ),
                      after: Image.file(File(widget.secondPhoto.image!),
                          width: compareScreenWidth,
                          height: compareScreenHeight,
                          fit: BoxFit.contain),
                      // Image.asset(
                      //   'assets/before.jpeg',
                      // ),
                      onValueChanged: (value) {
                        setState(() => this.value = value);
                      },
                    ),
                  ),
                  SizedBox(
                      width: compareScreenWidth,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(25.0),
                            child: InkWell(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                // padding: const EdgeInsets.all(25),
                                width: 30,
                                height: 30,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_back,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(25.0),
                            child: InkWell(
                              onTap: () => showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AddNonConformities(
                                      dependencyCurrentIndex:
                                          widget.dependencyCurrentIndex,
                                      areaCurrentIndex: widget.areaCurrentIndex,
                                      nonConfPhoto1: widget.firstPhoto,
                                      nonConfPhoto2: widget.secondPhoto,
                                    );
                                  }).whenComplete(() {
                                setState(() {});
                                Navigator.of(context).pop();
                                Navigator.of(context).pop();
                              }),
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Container(
                        padding: const EdgeInsets.all(5),
                        width: 100,
                        height: 50,
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.rectangle,
                            borderRadius:
                                BorderRadius.all(Radius.circular(20))),
                        child: Column(
                          children: [
                            Text(DateFormat('dd-MM-yyyy')
                                .format(widget.firstPhoto.dateTime!)),
                            Text(DateFormat('hh:mm a')
                                .format(widget.firstPhoto.dateTime!)),
                          ],
                        )),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: Container(
                        padding: const EdgeInsets.all(5),
                        width: 100,
                        height: 50,
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.rectangle,
                            borderRadius:
                                BorderRadius.all(Radius.circular(20))),
                        child: Column(
                          children: [
                            Text(DateFormat('dd-MM-yyyy')
                                .format(widget.secondPhoto.dateTime!)),
                            Text(DateFormat('hh:mm a')
                                .format(widget.secondPhoto.dateTime!)),
                          ],
                        )),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
