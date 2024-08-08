import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/theme/color.dart';
import '../../../theme/theme.dart';
import 'package:flutter/material.dart';
import '../../../utility/constants.dart';
import '../../../widgets/screen_navigation.dart';
import '../../../widgets/text_style.dart';
import '../../../component/camera/imagepreview.dart';
import '../../../component/camera/videoplayback.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart' as dep;
import 'dart:io' as dio;
import '../view_gallery.dart';

class NonConformities extends StatefulWidget {
  const NonConformities({super.key});

  @override
  State<NonConformities> createState() => _NonConformitiesState();
}

class _NonConformitiesState extends State<NonConformities> {
  List<dep.NonConformities> nonConformities = [];
  @override
  void initState() {
    if (Constants.inspection.dependencies != null &&
        Constants.inspection.dependencies!.isNotEmpty) {
      Constants.inspection.dependencies!.map((d) {
        int index = Constants.inspection.dependencies!.indexOf(d);
        Constants.inspection.dependencies![index].nonConformities ??= [];
        return Constants.inspection.dependencies![index].nonConformities!
            .map((nc) => nonConformities.add(nc))
            .toList();
      }).toList();
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          top: 0.02 * screenHeight,
          left: 0.095 * screenWidth,
        ),
        // padding: const EdgeInsets.only(
        //   left: 77,
        //   top: 5,
        // ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              //    left: MediaQuery.of(context).size.width * .09,
              right: MediaQuery.of(context).size.width * .09,
              top: MediaQuery.of(context).size.width * .07,
            ),
            child: Column(
              children: [
                if (nonConformities.isEmpty)
                  Center(
                    child: Text(
                      'No Data Available'.trr,
                      style: TextConstants.headingTextStyle1.copyWith(
                          fontSize: 34,
                          color: const Color.fromRGBO(35, 35, 35, 0.2)),
                    ),
                  )
                else
                  for (dep.NonConformities item in nonConformities)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                        decoration: BoxDecoration(
                            color: const Color.fromRGBO(166, 166, 166, 0.1),
                            border: Border.all(color: Colors.transparent)),
                        padding: const EdgeInsets.all(5),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if ((item.dependenciesConformitiesPhotos ?? [])
                                .isNotEmpty)
                              Row(
                                children: [
                                  SizedBox(
                                    width: 70,
                                    height: 70,
                                    child: item
                                            .dependenciesConformitiesPhotos![0]
                                            .image!
                                            .endsWith('.mp4')
                                        ? GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      VideoPlayerWidget(
                                                    videoPath: item
                                                        .dependenciesConformitiesPhotos![
                                                            0]
                                                        .image!,
                                                  ),
                                                ),
                                              );
                                            },
                                            child: Stack(
                                              children: [
                                                VideoPlayerWidget(
                                                  videoPath: item
                                                      .dependenciesConformitiesPhotos![
                                                          0]
                                                      .image!,
                                                  aspectRatio: 1.0,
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
                                          )
                                        : GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      ImagePreview(
                                                    imagePath: item
                                                        .dependenciesConformitiesPhotos![
                                                            0]
                                                        .image!,
                                                  ),
                                                ),
                                              );
                                            },
                                            child: Image.file(
                                              dio.File(item
                                                  .dependenciesConformitiesPhotos![
                                                      0]
                                                  .image!),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                  ),
                                  const SizedBox(width: 5),
                                ],
                              ),
                            if ((item.dependenciesConformitiesPhotos ?? [])
                                    .length ==
                                2)
                              SizedBox(
                                width: 70,
                                height: 70,
                                child: item.dependenciesConformitiesPhotos![1]
                                        .image!
                                        .endsWith('.mp4')
                                    ? GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  VideoPlayerWidget(
                                                videoPath: item
                                                    .dependenciesConformitiesPhotos![
                                                        1]
                                                    .image!,
                                              ),
                                            ),
                                          );
                                        },
                                        child: Stack(
                                          children: [
                                            VideoPlayerWidget(
                                              videoPath: item
                                                  .dependenciesConformitiesPhotos![
                                                      1]
                                                  .image!,
                                              aspectRatio: 1.0,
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
                                      )
                                    : GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ImagePreview(
                                                imagePath: item
                                                    .dependenciesConformitiesPhotos![
                                                        1]
                                                    .image!,
                                              ),
                                            ),
                                          );
                                        },
                                        child: Image.file(
                                          dio.File(item
                                              .dependenciesConformitiesPhotos![
                                                  1]
                                              .image!),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                              )
                            else if ((item.dependenciesConformitiesPhotos ?? [])
                                    .length >
                                2)
                              GestureDetector(
                                onTap: () {
                                  List<String> img = [];
                                  item.dependenciesConformitiesPhotos!.map((e) {
                                    if (e.image != null) img.add(e.image!);
                                  }).toList();
                                  nextScreen(
                                      context, ViewGallery(galleryPaths: img));
                                },
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SizedBox(
                                      width: 70,
                                      height: 70,
                                      child: Opacity(
                                        opacity: 0.3,
                                        child: item
                                                .dependenciesConformitiesPhotos![
                                                    1]
                                                .image!
                                                .endsWith('.mp4')
                                            ? Stack(
                                                children: [
                                                  VideoPlayerWidget(
                                                    videoPath: item
                                                        .dependenciesConformitiesPhotos![
                                                            1]
                                                        .image!,
                                                    aspectRatio: 1.0,
                                                  ),
                                                  const Center(
                                                    child: Icon(
                                                      Icons.play_arrow,
                                                      size: 50,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              )
                                            : Image.file(
                                                dio.File(item
                                                    .dependenciesConformitiesPhotos![
                                                        1]
                                                    .image!),
                                                fit: BoxFit.cover,
                                              ),
                                      ),
                                    ),
                                    Text(
                                      '+ ${(item.dependenciesConformitiesPhotos ?? []).length - 1}',
                                      style: setTextStyle(22, FontWeight.w700),
                                    )
                                  ],
                                ),
                              ),
                            Flexible(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 5),
                                child: Text(
                                  item.description ?? '',
                                  style: setTextStyle(
                                      screenWidth * 0.018, FontWeight.w400),
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ),

        //
        // Container(
        //   // width: 675,
        //   //height: 55,
        //   width: MediaQuery.of(context).size.shortestSide < 600
        //       ? 0.83 * screenWidth
        //       : 0.05 * screenWidth,
        //   height: MediaQuery.of(context).size.shortestSide < 600
        //       ? 0.14 * screenHeight
        //       : 0.05 * screenHeight,
        //   color: AppColors.divider.withOpacity(
        //     0.1,
        //   ),
        //   child: Padding(
        //     padding: EdgeInsets.only(
        //       left: 0.015 * screenWidth,
        //       top: 0.005 * screenHeight,
        //       bottom: 0.005 * screenHeight,
        //     ),
        //     child: Row(
        //       children: [
        //         Container(
        //           width: MediaQuery.of(context).size.shortestSide < 600
        //               ? 0.06 * screenWidth
        //               : 0.05 * screenWidth,
        //           height: MediaQuery.of(context).size.shortestSide < 600
        //               ? 0.12 * screenHeight
        //               : 0.05 * screenHeight,
        //           // width: 46,
        //           // height: 46,
        //           color: Colors.red,
        //         ),
        //         SizedBox(
        //           width: 0.01 * screenWidth,
        //         ),
        //         Container(
        //           width: MediaQuery.of(context).size.shortestSide < 600
        //               ? 0.06 * screenWidth
        //               : 0.05 * screenWidth,
        //           height: MediaQuery.of(context).size.shortestSide < 600
        //               ? 0.12 * screenHeight
        //               : 0.05 * screenHeight,
        //           color: Colors.red,
        //         ),
        //         SizedBox(
        //           width: 0.01 * screenWidth,
        //         ),
        //         Container(
        //           width: MediaQuery.of(context).size.shortestSide < 600
        //               ? 0.6 * screenWidth
        //               : 0.05 * screenWidth,
        //           height: MediaQuery.of(context).size.shortestSide < 600
        //               ? 0.5 * screenHeight
        //               : 0.05 * screenHeight,
        //           // color: Colors.red,
        //           child: Padding(
        //             padding: EdgeInsets.only(
        //               top: 0.02 * screenHeight,
        //               left: 0.005 * screenWidth,
        //             ),
        //             child: Text(
        //               "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut consectetur adipiscing elit, sed do eiusmod tempor incididunt ut",
        //               style: TextConstants.subheadingTextStyle1.copyWith(
        //                 color: AppColors.text,
        //                 fontSize: 0.013 * screenWidth,
        //                 //fontSize: 10
        //               ),
        //             ),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
        //
      ),
    );
  }
}
