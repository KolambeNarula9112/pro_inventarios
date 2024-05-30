import 'dart:convert';
import 'dart:io';

import 'package:fabioo/clean_architecture/features/template/presentation/views/add_new.dart';
import 'package:fabioo/clean_architecture/features/template/presentation/views/areas_detail.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/component/camera/imagepreview.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';

import 'package:fabioo/pages/tabPages/view_gallery.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/dependencies/areas/add_non_conformities.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';

class DependenciesDetails extends StatefulWidget {
  final int currentIndex;
  const DependenciesDetails({required this.currentIndex, Key? key})
      : super(key: key);

  @override
  State<DependenciesDetails> createState() => _DependenciesDetailsState();
}

class _DependenciesDetailsState extends State<DependenciesDetails>
    with TickerProviderStateMixin {
  List<String> selectedItems = [];
  late int currentIndex;
  int tabIndex = 0;
  String? selectedItem;
  late TabController tabController;
  TextEditingController cameraDescriptionController = TextEditingController();
  TextEditingController nonConformitiesDescriptionController =
      TextEditingController();

  callbackFunction() {
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    currentIndex = widget.currentIndex;
    initializeControllers();
    tabController.addListener(() {
      tabIndex = tabController.index;
      setState(() {});
    });
  }

  initializeControllers() {
    cameraDescriptionController.clear();
    if (Constants.template.dependencies?[currentIndex].description != null) {
      cameraDescriptionController = TextEditingController(
          text: Constants.template.dependencies?[currentIndex].description);
    }
  }

  @override
  Widget build(BuildContext context) {
    debugPrint(
        'inside dependency details: ${jsonEncode(Constants.template.dependencies?[currentIndex])}');
    debugPrint(
        'inside dependency details 2: ${(Constants.template.dependencies?[currentIndex].toJson())}');
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: AppColors.dependency,
              // width: 180,
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.235 * screenWidth
                  : 0.05 * screenWidth,
              child: ListView(
                // shrinkWrap: true,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: ListTile(
                      contentPadding: EdgeInsetsDirectional.symmetric(
                        horizontal: 0.02 * screenWidth,
                        vertical: -0.2 * screenHeight,
                      ),
                      visualDensity: const VisualDensity(
                        horizontal: 0,
                        vertical: -4,
                      ),
                      title: Text(
                        'Dependencies',
                        style: TextConstants.headingTextStyle3.copyWith(
                          fontSize: 0.018 * screenWidth,
                          color: AppColors.white,
                        ),
                      ),
                      trailing: Image.asset(
                        "assets/navigation.png",
                        height: 0.1 * screenHeight,
                        width: 0.02 * screenWidth,
                      ),
                    ),
                  ),
                  const Divider(
                    color: AppColors.white,
                    height: 0,
                  ),
                  for (int i = 0;
                      i < (Constants.template.dependencies ?? []).length;
                      i++)
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            currentIndex = i;
                            initializeControllers();
                            setState(() {});
                          },
                          child: ListTile(
                            visualDensity: const VisualDensity(
                              horizontal: 0,
                              vertical: -4,
                            ),
                            title: Text(
                              Constants.template.dependencies?[i].name ?? '',
                              style: TextConstants.subheadingTextStyle1
                                  .copyWith(
                                      color: i == currentIndex
                                          ? AppColors.primary
                                          : AppColors.white,
                                      fontSize: 0.015 * screenWidth),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              size: 0.015 * screenWidth,
                              color: i == currentIndex
                                  ? AppColors.primary
                                  : AppColors.white,
                            ),
                          ),
                        ),
                        if (i + 1 !=
                            (Constants.template.dependencies ?? []).length)
                          const Divider(
                            color: AppColors.white,
                            height: 0,
                          )
                      ],
                    ),
                ],
              ),
            ),
            Expanded(
              child: NestedScrollView(
                headerSliverBuilder:
                    (BuildContext context, bool innerBoxIsScrolled) => [],
                body: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        IconButton(
                            onPressed: () {
                              popScreen(context);
                            },
                            icon: Image.asset(
                              "assets/back_arrow.png",
                              height: 0.04 * screenHeight,
                              color: AppColors.text,
                            )),
                        const Expanded(child: SizedBox()),
                        Text(
                          '',
                          style: TextConstants.bodyTextStyle4.copyWith(
                            fontSize: 0.02 * screenWidth,
                          ),
                        ),
                        const Expanded(child: SizedBox()),
                        /*IconButton(
                            onPressed: () {},
                            icon: Image.asset(
                              "assets/attachment.png",
                              height: 0.045 * screenHeight,
                            ))*/
                      ],
                    ),
                    /*
                    const Divider(height: 1),
                    TabBar(
                      controller: tabController,
                      dividerHeight: 0,
                      labelColor: AppColors.primary,
                      indicatorColor: AppColors.primary,
                      labelStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                      unselectedLabelStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w400),
                      tabs: [
                        const Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.camera_alt,
                                size: 25,
                              ),
                              SizedBox(width: 5),
                              Text('Camera'),
                            ],
                          ),
                        ),
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              tabIndex == 1
                                  ? Image.asset(
                                      "assets/non_conformities_selected.png",
                                      scale: 2.2,
                                    )
                                  : Image.asset(
                                      "assets/non_conformities_unselected.png",
                                      scale: 2.2,
                                    ),
                              const SizedBox(width: 5),
                              const Text('Non-Conformities'),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Flexible(
                      child: Padding(
                        padding: EdgeInsets.only(
                            left: 20,
                            right: 20,
                            bottom: MediaQuery.of(context).viewInsets.bottom,
                            top: 10),
                        child: TabBarView(
                          controller: tabController,
                          children: [
                            SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Description',
                                    style: TextConstants.headingTextStyle1
                                        .copyWith(
                                      fontSize: 0.015 * screenWidth,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  TextFormField(
                                    controller: cameraDescriptionController,
                                    cursorColor: Colors.black,
                                    minLines: 4,
                                    maxLines: 4,
                                    onChanged: (val) {
                                      Constants
                                          .template
                                          .dependencies?[currentIndex]
                                          .description = val;
                                      Constants.myLocalDB.put(
                                          Constants.currentInspectionId,
                                          Constants.template.toJson());
                                    },
                                    decoration: InputDecoration(
                                      hintText: 'Write Description',
                                      hintStyle: TextStyle(
                                        fontSize: 0.015 * screenWidth,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black.withOpacity(0.3),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 5),
                                      enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          borderSide: const BorderSide(
                                              width: 0.5,
                                              color: Color.fromRGBO(
                                                  166, 166, 166, 1))),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          borderSide: const BorderSide(
                                              width: 0.5,
                                              color: Color.fromRGBO(
                                                  166, 166, 166, 1))),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: <Widget>[
                                        CameraModule(
                                          tabName: 'DependencyCamera',
                                          dependencyCurrentIndex: currentIndex,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      if ((Constants
                                                  .template
                                                  .dependencies?[currentIndex]
                                                  .nonConformities ??
                                              [])
                                          .isEmpty)
                                        Center(
                                          child: Text(
                                            'No Data Available',
                                            style: TextConstants
                                                .headingTextStyle1
                                                .copyWith(
                                                    fontSize: 34,
                                                    color: const Color.fromRGBO(
                                                        35, 35, 35, 0.2)),
                                          ),
                                        )
                                      else
                                        for (NonConformities item in Constants
                                            .template
                                            .dependencies![currentIndex]
                                            .nonConformities!)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 10),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  color: const Color.fromRGBO(
                                                      166, 166, 166, 0.1),
                                                  border: Border.all(
                                                      color:
                                                          Colors.transparent)),
                                              padding: const EdgeInsets.all(5),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  if ((item.dependenciesConformitiesPhotos ??
                                                          [])
                                                      .isNotEmpty)
                                                    Row(
                                                      children: [
                                                        SizedBox(
                                                          width: 70,
                                                          height: 70,
                                                          child: item
                                                                  .dependenciesConformitiesPhotos![
                                                                      0]
                                                                  .endsWith(
                                                                      '.mp4')
                                                              ? GestureDetector(
                                                                  onTap: () {
                                                                    Navigator
                                                                        .push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                VideoPlayerWidget(
                                                                          videoPath:
                                                                              item.dependenciesConformitiesPhotos![0],
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                  child: Stack(
                                                                    children: [
                                                                      VideoPlayerWidget(
                                                                        videoPath:
                                                                            item.dependenciesConformitiesPhotos![0],
                                                                        aspectRatio:
                                                                            1.0,
                                                                      ),
                                                                      const Center(
                                                                        child:
                                                                            Icon(
                                                                          Icons
                                                                              .play_arrow,
                                                                          size:
                                                                              50,
                                                                          color:
                                                                              Colors.white,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                )
                                                              : GestureDetector(
                                                                  onTap: () {
                                                                    Navigator
                                                                        .push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                ImagePreview(
                                                                          imagePath:
                                                                              item.dependenciesConformitiesPhotos![0],
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                  child: Image
                                                                      .file(
                                                                    File(item
                                                                        .dependenciesConformitiesPhotos![0]),
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                ),
                                                        ),
                                                        const SizedBox(
                                                            width: 5),
                                                      ],
                                                    ),
                                                  if ((item.dependenciesConformitiesPhotos ??
                                                              [])
                                                          .length ==
                                                      2)
                                                    SizedBox(
                                                      width: 70,
                                                      height: 70,
                                                      child: item
                                                              .dependenciesConformitiesPhotos![
                                                                  1]
                                                              .endsWith('.mp4')
                                                          ? GestureDetector(
                                                              onTap: () {
                                                                Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                    builder:
                                                                        (context) =>
                                                                            VideoPlayerWidget(
                                                                      videoPath:
                                                                          item.dependenciesConformitiesPhotos![
                                                                              1],
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                              child: Stack(
                                                                children: [
                                                                  VideoPlayerWidget(
                                                                    videoPath:
                                                                        item.dependenciesConformitiesPhotos![
                                                                            1],
                                                                    aspectRatio:
                                                                        1.0,
                                                                  ),
                                                                  const Center(
                                                                    child: Icon(
                                                                      Icons
                                                                          .play_arrow,
                                                                      size: 50,
                                                                      color: Colors
                                                                          .white,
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
                                                                    builder:
                                                                        (context) =>
                                                                            ImagePreview(
                                                                      imagePath:
                                                                          item.dependenciesConformitiesPhotos![
                                                                              1],
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                              child: Image.file(
                                                                File(item
                                                                    .dependenciesConformitiesPhotos![1]),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                    )
                                                  else if ((item.dependenciesConformitiesPhotos ??
                                                              [])
                                                          .length >
                                                      2)
                                                    GestureDetector(
                                                      onTap: () {
                                                        nextScreen(
                                                            context,
                                                            ViewGallery(
                                                                galleryPaths: item
                                                                    .dependenciesConformitiesPhotos!));
                                                      },
                                                      child: Stack(
                                                        alignment:
                                                            Alignment.center,
                                                        children: [
                                                          SizedBox(
                                                            width: 70,
                                                            height: 70,
                                                            child: Opacity(
                                                              opacity: 0.3,
                                                              child: item
                                                                      .dependenciesConformitiesPhotos![
                                                                          1]
                                                                      .endsWith(
                                                                          '.mp4')
                                                                  ? Stack(
                                                                      children: [
                                                                        VideoPlayerWidget(
                                                                          videoPath:
                                                                              item.dependenciesConformitiesPhotos![1],
                                                                          aspectRatio:
                                                                              1.0,
                                                                        ),
                                                                        const Center(
                                                                          child:
                                                                              Icon(
                                                                            Icons.play_arrow,
                                                                            size:
                                                                                50,
                                                                            color:
                                                                                Colors.white,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    )
                                                                  : Image.file(
                                                                      File(item
                                                                          .dependenciesConformitiesPhotos![1]),
                                                                      fit: BoxFit
                                                                          .cover,
                                                                    ),
                                                            ),
                                                          ),
                                                          Text(
                                                            '+ ${(item.dependenciesConformitiesPhotos ?? []).length - 1}',
                                                            style: setTextStyle(
                                                                22,
                                                                FontWeight
                                                                    .w700),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  Flexible(
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 5),
                                                      child: Text(
                                                        item.description ?? '',
                                                        style: setTextStyle(
                                                            screenWidth * 0.018,
                                                            FontWeight.w400),
                                                        maxLines: 4,
                                                        overflow: TextOverflow
                                                            .ellipsis,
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
                                Positioned(
                                  bottom: 10,
                                  left: 125,
                                  right: 125,
                                  child: MaterialButton(
                                    onPressed: () {
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AddNonConformities(
                                              dependencyCurrentIndex:
                                                  currentIndex,
                                            );
                                          }).whenComplete(() {
                                        setState(() {});
                                      });
                                    },
                                    color: AppColors.primary,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5)),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 60, vertical: 10),
                                    child: Text(
                                      'Add',
                                      style: TextConstants.bodyTextStyle4
                                          .copyWith(fontSize: 18),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  */
                  ],
                ),
              ),
            ),
            Container(
              color: AppColors.dependency,
              width: 163,
              height: 410,
              child: ListView(
                children: [
                  ListTile(
                    contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 12,
                      vertical: -10,
                    ),
                    visualDensity: const VisualDensity(
                      horizontal: 0,
                      vertical: -4,
                    ),
                    title: const Padding(
                      padding: EdgeInsets.only(left: 30),
                      child: Center(
                        child: Text(
                          'Areas',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    trailing: Image.asset(
                      "assets/navigation.png",
                      height: 32,
                      width: 32,
                    ),
                  ),
                  const Divider(
                    color: Colors.white,
                    height: 0,
                  ),
                  for (int i = 0;
                      i <
                          (Constants.template.dependencies?[currentIndex]
                                      .areas ??
                                  [])
                              .length;
                      i++)
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            nextScreen(
                                context,
                                AreasDetail(
                                    dependencyCurrentIndex: currentIndex,
                                    areaCurrentIndex: i));
                          },
                          child: ListTile(
                            visualDensity: const VisualDensity(
                              horizontal: 0,
                              vertical: -4,
                            ),
                            title: Text(
                              Constants.template.dependencies?[currentIndex]
                                      .areas?[i].name ??
                                  '',
                              style: TextConstants.subheadingTextStyle1
                                  .copyWith(
                                      color: AppColors.white,
                                      fontSize: 0.015 * screenWidth),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              size: 0.015 * screenWidth,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                        if (i + 1 !=
                            (Constants.template.dependencies?[currentIndex]
                                        .areas ??
                                    [])
                                .length)
                          Divider(
                            color: Colors.white.withOpacity(0.5),
                            height: 0,
                          ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        height: 34,
        width: 34,
        child: FloatingActionButton(
          onPressed: () {
            nextScreen(
                context,
                AddNew(
                    callback: callbackFunction,
                    title:
                        Constants.template.dependencies?[currentIndex].name ??
                            '',
                    currentIndex: currentIndex));
          },
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.0),
          ),
          child: const Icon(
            Icons.add,
          ), // Set the desired color
        ),
      ),
    );
  }
}
