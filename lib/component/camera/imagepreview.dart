import 'dart:io';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../clean_architecture/core/utils/debugger.dart';
import '../../clean_architecture/core/utils/ss.dart';
import '../../model/inspectionModel/inspections_model.dart';
import '../../model/photos_model.dart';
import '../../utility/constants.dart';

final List<String> imgList = [
  'https://images.unsplash.com/photo-1520342868574-5fa3804e551c?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=6ff92caffcdd63681a35134a6770ed3b&auto=format&fit=crop&w=1951&q=80',
  'https://images.unsplash.com/photo-1522205408450-add114ad53fe?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=368f45b0888aeb0b7b08e3a1084d3ede&auto=format&fit=crop&w=1950&q=80',
  'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=94a1e718d89ca60a6337a6008341ca50&auto=format&fit=crop&w=1950&q=80',
  'https://images.unsplash.com/photo-1523205771623-e0faa4d2813d?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=89719a0d55dd05e2deae4120227e6efc&auto=format&fit=crop&w=1953&q=80',
  'https://images.unsplash.com/photo-1508704019882-f9cf40e475b4?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=8c6e5e3aba713b17aa1fe71ab4f0ae5b&auto=format&fit=crop&w=1352&q=80',
  'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=a0c8d632e977f94e5d312d9893258f59&auto=format&fit=crop&w=1355&q=80'
];
final List<Widget> imageSliders = imgList
    .map((item) => Container(
          child: Container(
            margin: EdgeInsets.all(5.0),
            child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(5.0)),
                child: Stack(
                  children: <Widget>[
                    Image.network(item, fit: BoxFit.cover, width: 1000.0),
                    Positioned(
                      bottom: 0.0,
                      left: 0.0,
                      right: 0.0,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color.fromARGB(200, 0, 0, 0),
                              Color.fromARGB(0, 0, 0, 0)
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 20.0),
                        child: Text(
                          'No. ${imgList.indexOf(item)} image',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
          ),
        ))
    .toList();

class ImagePreview extends StatefulWidget {
  final String imagePath;
  final String? tabName, sideTabName;
  final int dependencyCurrentIndex, areaCurrentIndex;

  const ImagePreview(
      {super.key,
      this.dependencyCurrentIndex = -1,
      this.areaCurrentIndex = -1,
      required this.imagePath,
      this.tabName,
      this.sideTabName});

  @override
  State<ImagePreview> createState() => _ImagePreview();
}

class _ImagePreview extends State<ImagePreview> {
  List<PhotosModel> capturedPhotoFiles = [];
  late int dependencyCurrentIndex, areaCurrentIndex;
  bool dataFetched = false;

  @override
  void initState() {
    super.initState();
    dependencyCurrentIndex = widget.dependencyCurrentIndex;
    areaCurrentIndex = widget.areaCurrentIndex;
    getPhotos();
  }

  getPhotos() {
    capturedPhotoFiles = [];
    switch (widget.tabName) {
      case 'Dependencies':
        for (PhotosModel path
            in (Constants.inspection.dependencyPhotos ?? [])) {
          //capturedFiles.add(XFile(path.image!));
          capturedPhotoFiles.add(path);
        }
        Debug("camera_module_type_1",
            [Constants.inspection.dependencyPhotos, capturedPhotoFiles]);
        break;
      case 'DependencyCamera':
        for (PhotosModel path in (Constants.inspection
                .dependencies?[dependencyCurrentIndex].dependenciesPhotos ??
            [])) {
          //capturedFiles.add(XFile(path.image!));
          capturedPhotoFiles.add(path);
        }
        break;
      case 'AreaCamera':
        for (PhotosModel path in (Constants
                .inspection
                .dependencies?[dependencyCurrentIndex]
                .areas?[areaCurrentIndex]
                .areasPhotos ??
            [])) {
          //capturedFiles.add(XFile(path.image!));
          capturedPhotoFiles.add(path);
        }
        break;
      case 'Basics':
        for (BasicInformation basicInfo
            in Constants.inspection.basicInformation ?? []) {
          if (basicInfo.metertype == widget.sideTabName) {
            for (PhotosModel path in basicInfo.basicPhotos ?? []) {
              //capturedFiles.add(XFile(path.image!));
              capturedPhotoFiles.add(path);
            }
            break;
          }
        }
        break;
      default:
    }
    dataFetched = true;
    setState(() {});
  }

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
              child: Container(
                  child: CarouselSlider(
                    options: CarouselOptions(),
                    items: imgList
                        .map((item) => Container(
                      child: Center(
                          child:
                          Image.file(File(widget.imagePath), fit: BoxFit.cover, width: 1000)),
                    ))
                        .toList(),
                  ))

              // Image.file(
              //   fit: BoxFit.fitHeight,
              //   File(
              //     widget.imagePath,
              //   ),
              // ),
            ),
            SizedBox(width: 40),
            SizedBox(width: size.width! * 0.1),
          ],
        ),
      ),
    );
  }
}
