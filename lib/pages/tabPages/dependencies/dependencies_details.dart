import 'dart:convert';
import 'dart:io';
import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/clean_architecture/features/area_master/presentation/components/AddAreaDialog.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/component/camera/imagepreview.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/component/attachment_view.dart';
import 'package:fabioo/component/popupmenu/popup_dependency.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/pages/tabPages/Dependencies/add_new.dart';
import 'package:fabioo/pages/tabPages/dependencies/areas.dart' as areas;
import 'package:fabioo/model/inspectionModel/dependencies.dart' as dep_model;
import 'package:fabioo/pages/tabPages/view_gallery.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/dependencies/areas/add_non_conformities.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../clean_architecture/core/utils/debugger.dart';
import '../../../clean_architecture/core/utils/dialog.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';
import '../../../clean_architecture/core/utils/text.dart';
import '../../../clean_architecture/features/dependency/edit_non_conformities.dart';
import '../../../clean_architecture/features/template/utility/edit_dialog.dart';
import '../../../model/dependenciesModel/dependencies_types_model.dart';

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
  String selectedValue = '';
  late TabController tabController;
  TextEditingController cameraDescriptionController = TextEditingController();
  TextEditingController nonConformitiesDescriptionController =
      TextEditingController();

  callbackFunction() {
    updateCheckboxList();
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
    updateCheckboxList();
    //initCommonAreas();
  }

  // void initCommonAreas() {
  //   final commonAreas = Constants.myLocalDB.get(Constants.commonAreaKey);
  //   final List<Areas> commonArea = [];
  //   if (commonAreas != null) {
  //     final commonAreasJson = jsonDecode(commonAreas);
  //     (commonAreasJson as List).map((e) {
  //       commonArea.add(Areas.fromJson(e));
  //     }).toList();
  //   }
  //   Constants.commonArea = commonArea;
  // }

  initializeControllers() {
    cameraDescriptionController.clear();
    if (Constants.inspection.dependencies?[currentIndex].description != null) {
      cameraDescriptionController = TextEditingController(
          text: Constants.inspection.dependencies?[currentIndex].description);
    }
  }

  String? attachment;

  updateCheckboxList() {
    deleteCheckboxStatus = [];
    (Constants.inspection.dependencies?[widget.currentIndex].areas ?? [])
        .map((e) => deleteCheckboxStatus.add(false))
        .toList();
  }

  List<bool> deleteCheckboxStatus = [];
  bool deleteMode = false;

  @override
  Widget build(BuildContext context) {
    // debugPrint(
    //     'inside dependency details: ${jsonEncode(Constants.inspection.dependencies?[currentIndex])}');
    // debugPrint(
    //     'inside dependency details 2: ${(Constants.inspection.dependencies?[currentIndex].toJson())}');
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Container(
                color: Colors.transparent,
                // width: 180,
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.235 * screenWidth
                    : 0.05 * screenWidth,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 1),
                      child: ListTile(
                        tileColor: Bw.deepBlue,
                        shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(7))),
                        contentPadding: EdgeInsetsDirectional.symmetric(
                          horizontal: 0.02 * screenWidth,
                          vertical: -0.2 * screenHeight,
                        ),
                        visualDensity: const VisualDensity(
                          horizontal: 0,
                          vertical: -4,
                        ),
                        title: Text(
                          'Dependencies'.trr,
                          style: TextConstants.headingTextStyle3.copyWith(
                            fontSize: 0.018 * screenWidth,
                            color: AppColors.white,
                          ),
                        ),
                        trailing: Image.asset(
                          color: Bw.deepBlue,
                          "assets/navigation.png",
                          height: 0.1 * screenHeight,
                          width: 0.02 * screenWidth,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        // shrinkWrap: true,
                        children: [
                          for (int i = 0;
                              i <
                                  (Constants.inspection.dependencies ?? [])
                                      .length;
                              i++)
                            Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    currentIndex = i;
                                    initializeControllers();
                                    setState(() {});
                                  },
                                  child: Container(
                                    height: 30,
                                    margin: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                        color: i == currentIndex
                                            ? Bw.lightBlue
                                            : Colors.transparent,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(7))),
                                    child: ListTile(
                                      minTileHeight: 10,
                                      visualDensity: const VisualDensity(
                                        horizontal: 0,
                                        vertical: -4,
                                      ),
                                      title: futureText(
                                        Constants.inspection.dependencies?[i]
                                                .name ??
                                            '',
                                        style: TextConstants
                                            .subheadingTextStyle1
                                            .copyWith(
                                                color: i == currentIndex
                                                    ? Bw.pureWhite
                                                    : Bw.lightBlue,
                                                fontSize: 0.013 * screenWidth,
                                                fontWeight: FontWeight.w700),
                                      ),
                                      trailing: Icon(
                                        weight: 5,
                                        Icons.arrow_forward_ios,
                                        size: 0.013 * screenWidth,
                                        color: i == currentIndex
                                            ? Bw.pureWhite
                                            : Bw.lightBlue,
                                      ),
                                    ),
                                  ),
                                ),
                                // if (i + 1 !=
                                //     (Constants.inspection.dependencies ?? []).length)
                                Divider(
                                  color: Colors.grey[350],
                                  height: 0,
                                )
                              ],
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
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
                          'Photos'.trr,
                          style: TextConstants.bodyTextStyle4.copyWith(
                            fontSize: 0.02 * screenWidth,
                          ),
                        ),
                        const Expanded(child: SizedBox()),
                        IconButton(
                            onPressed: () {
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return const AttachmentView();
                                  });
                            },
                            icon: Image.asset(
                              "assets/attachment.png",
                              height: 0.045 * screenHeight,
                            ))
                      ],
                    ),
                    const Divider(height: 1),
                    TabBar(
                      controller: tabController,
                      dividerHeight: 0,
                      labelColor: Bw.deepBlue,
                      indicatorColor: Bw.deepBlue,
                      labelStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                      unselectedLabelStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w400),
                      tabs: const [
                        Tab(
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
                              Icon(
                                Icons.note_alt,
                                size: 25,
                              ),
                              // tabIndex == 1
                              //     ? Image.asset(
                              //         "assets/non_conformities_selected.png",
                              //         scale: 2.2,
                              //       )
                              //     : Image.asset(
                              //         "assets/non_conformities_unselected.png",
                              //         scale: 2.2,
                              //       ),
                              SizedBox(width: 5),
                              Text('Non-Conformities'),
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
                                    'Description'.trr,
                                    style: TextConstants.headingTextStyle1
                                        .copyWith(
                                      fontSize: 0.015 * screenWidth,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    width: screenWidth * 0.460,
                                    child: TextFormField(
                                      controller: cameraDescriptionController,
                                      cursorColor: Colors.black,
                                      minLines: 4,
                                      maxLines: 4,
                                      showCursor: true,
                                      readOnly: true,
                                      onTap: () {
                                        fullScreenKeyboard(context,
                                            cameraDescriptionController.text,
                                            (text) {
                                          cameraDescriptionController.text =
                                              text;
                                          Constants
                                              .inspection
                                              .dependencies?[currentIndex]
                                              .description = text;
                                          Constants.myLocalDB.put(
                                              Constants.currentInspectionId,
                                              Constants.inspection.toJson());
                                        });
                                      },
                                      decoration: InputDecoration(
                                        hintText: 'Write Description'.trr,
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
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    width: screenWidth * 0.460,
                                    child: CameraModule(
                                      tabName: 'DependencyCamera',
                                      dependencyCurrentIndex: currentIndex,
                                      parentWidth: screenWidth * 0.460,
                                      gridSize: 4,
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
                                                  .inspection
                                                  .dependencies?[currentIndex]
                                                  .nonConformities ??
                                              [])
                                          .isEmpty)
                                        Center(
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                                top: screenHeight * 0.10),
                                            child: Text(
                                              'No Data Available'.trr,
                                              style: TextConstants
                                                  .headingTextStyle1
                                                  .copyWith(
                                                      fontSize: 34,
                                                      color:
                                                          const Color.fromRGBO(
                                                              35, 35, 35, 0.2)),
                                            ),
                                          ),
                                        )
                                      else
                                        for (NonConformities item in Constants
                                            .inspection
                                            .dependencies![currentIndex]
                                            .nonConformities!)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 10),
                                            child: InkWell(
                                              onLongPress: () {
                                                showDialog(
                                                    context: context,
                                                    builder: (context) {
                                                      return EditNonConformities(
                                                        nonConf: item,
                                                        dependencyCurrentIndex:
                                                            currentIndex,
                                                      );
                                                    }).whenComplete(() {
                                                  setState(() {});
                                                });
                                              },
                                              child: Stack(
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 5.0,
                                                            right: 5.0),
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                          color: item.checkout ==
                                                                      null ||
                                                                  item.checkout ==
                                                                      false
                                                              ? const Color
                                                                  .fromRGBO(166,
                                                                  166, 166, 0.1)
                                                              : Bw
                                                                  .lightBlueTranslucent,
                                                          border: Border.all(
                                                              color: Colors
                                                                  .transparent)),
                                                      padding:
                                                          const EdgeInsets.all(
                                                              5),
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          // if (Constants
                                                          //         .inspection.type ==
                                                          //     "conference")
                                                          //   Checkbox(
                                                          //       visualDensity:
                                                          //           const VisualDensity(
                                                          //               horizontal:
                                                          //                   -4),
                                                          //       value:
                                                          //           item.resolved ??
                                                          //               false,
                                                          //       onChanged:
                                                          //           (bool? val) {
                                                          //         final index = Constants
                                                          //             .inspection
                                                          //             .dependencies![
                                                          //                 currentIndex]
                                                          //             .nonConformities!
                                                          //             .indexOf(item);
                                                          //
                                                          //         // Constants.inspection
                                                          //         //             .dependencies![currentIndex].nonConformities![
                                                          //         //         index] =
                                                          //         //     NonConformities(
                                                          //         //         dependenciesConformitiesPhotos:
                                                          //         //             item
                                                          //         //                 .dependenciesConformitiesPhotos,
                                                          //         //         description: item
                                                          //         //             .description,
                                                          //         //         type: item.type,
                                                          //         //         cost: item.cost,
                                                          //         //         resolved:
                                                          //         //             item.resolved ==
                                                          //         //                     null
                                                          //         //                 ? true
                                                          //         //                 : !item
                                                          //         //                     .resolved!,
                                                          //         //         checkout: item
                                                          //         //             .checkout);
                                                          //
                                                          //         Constants
                                                          //             .inspection
                                                          //             .dependencies![
                                                          //                 currentIndex]
                                                          //             .nonConformities![
                                                          //                 index]
                                                          //             .resolved = item
                                                          //                     .resolved ==
                                                          //                 null
                                                          //             ? true
                                                          //             : !item
                                                          //                 .resolved!;
                                                          //
                                                          //         Constants.myLocalDB
                                                          //             .put(
                                                          //                 Constants
                                                          //                     .currentInspectionId,
                                                          //                 Constants
                                                          //                     .inspection
                                                          //                     .toJson())
                                                          //             .then((value) =>
                                                          //                 setState(
                                                          //                     () {}))
                                                          //             .onError((error,
                                                          //                     stackTrace) =>
                                                          //                 Debug(
                                                          //                     "dependency_non_conformity_resolved_save_error",
                                                          //                     error));
                                                          //       }),
                                                          //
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
                                                                          .image!
                                                                          .endsWith(
                                                                              '.mp4')
                                                                      ? GestureDetector(
                                                                          onTap:
                                                                              () {
                                                                            Navigator.push(
                                                                              context,
                                                                              MaterialPageRoute(
                                                                                builder: (context) => VideoPlayerWidget(
                                                                                  videoPath: item.dependenciesConformitiesPhotos![0].image!,
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                          child:
                                                                              Stack(
                                                                            children: [
                                                                              VideoPlayerWidget(
                                                                                videoPath: item.dependenciesConformitiesPhotos![0].image!,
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
                                                                          onTap:
                                                                              () {
                                                                            Navigator.push(
                                                                              context,
                                                                              MaterialPageRoute(
                                                                                builder: (context) => ImagePreview(
                                                                                  imagePath: item.dependenciesConformitiesPhotos![0].image!,
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                          child:
                                                                              Image.file(
                                                                            File(item.dependenciesConformitiesPhotos![0].image!),
                                                                            fit:
                                                                                BoxFit.cover,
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
                                                                      .image!
                                                                      .endsWith(
                                                                          '.mp4')
                                                                  ? GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        Navigator
                                                                            .push(
                                                                          context,
                                                                          MaterialPageRoute(
                                                                            builder: (context) =>
                                                                                VideoPlayerWidget(
                                                                              videoPath: item.dependenciesConformitiesPhotos![1].image!,
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                      child:
                                                                          Stack(
                                                                        children: [
                                                                          VideoPlayerWidget(
                                                                            videoPath:
                                                                                item.dependenciesConformitiesPhotos![1].image!,
                                                                            aspectRatio:
                                                                                1.0,
                                                                          ),
                                                                          const Center(
                                                                            child:
                                                                                Icon(
                                                                              Icons.play_arrow,
                                                                              size: 50,
                                                                              color: Colors.white,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    )
                                                                  : GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        Navigator
                                                                            .push(
                                                                          context,
                                                                          MaterialPageRoute(
                                                                            builder: (context) =>
                                                                                ImagePreview(
                                                                              imagePath: item.dependenciesConformitiesPhotos![1].image!,
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                      child: Image
                                                                          .file(
                                                                        File(item
                                                                            .dependenciesConformitiesPhotos![1]
                                                                            .image!),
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
                                                                List<String>
                                                                    img = [];
                                                                item.dependenciesConformitiesPhotos!
                                                                    .map((e) {
                                                                  if (e.image !=
                                                                      null)
                                                                    img.add(e
                                                                        .image!);
                                                                }).toList();
                                                                nextScreen(
                                                                    context,
                                                                    ViewGallery(
                                                                        galleryPaths:
                                                                            img));
                                                              },
                                                              child: Stack(
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                children: [
                                                                  SizedBox(
                                                                    width: 70,
                                                                    height: 70,
                                                                    child:
                                                                        Opacity(
                                                                      opacity:
                                                                          0.3,
                                                                      child: item
                                                                              .dependenciesConformitiesPhotos![1]
                                                                              .image!
                                                                              .endsWith('.mp4')
                                                                          ? Stack(
                                                                              children: [
                                                                                VideoPlayerWidget(
                                                                                  videoPath: item.dependenciesConformitiesPhotos![1].image!,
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
                                                                              File(item.dependenciesConformitiesPhotos![1].image!),
                                                                              fit: BoxFit.cover,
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
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          5),
                                                              child: Text(
                                                                item.description ??
                                                                    '',
                                                                style: setTextStyle(
                                                                    screenWidth *
                                                                        0.018,
                                                                    FontWeight
                                                                        .w400),
                                                                maxLines: 4,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                              ),
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    top: 0,
                                                    right: 0,
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        deleteDialog(context,
                                                            () {
                                                          List<NonConformities>
                                                              nonConformities =
                                                              (Constants
                                                                          .inspection
                                                                          .dependencies?[
                                                                              currentIndex]
                                                                          .nonConformities ??
                                                                      [])
                                                                  .where((nc) =>
                                                                      nc.id !=
                                                                      item.id)
                                                                  .toList();

                                                          if (nonConformities
                                                              .isNotEmpty) {
                                                            Constants
                                                                    .inspection
                                                                    .dependencies![
                                                                        currentIndex]
                                                                    .nonConformities =
                                                                nonConformities;
                                                          } else {
                                                            Constants
                                                                .inspection
                                                                .dependencies![
                                                                    currentIndex]
                                                                .nonConformities = null;
                                                          }
                                                          setState(() {
                                                            Constants.myLocalDB.put(
                                                                Constants
                                                                    .currentInspectionId,
                                                                Constants
                                                                    .inspection
                                                                    .toJson());
                                                          });
                                                        });
                                                      },
                                                      child: Image.asset(
                                                        height: 20,
                                                        width: 20,
                                                        "assets/delete.png",
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  bottom: 10,
                                  left: screenWidth * 0.10,
                                  right: screenWidth * 0.10,
                                  child: MaterialButton(
                                    onPressed: () {
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AddNonConformities(
                                              description:
                                                  cameraDescriptionController
                                                      .text,
                                              dependencyCurrentIndex:
                                                  currentIndex,
                                            );
                                          }).whenComplete(() {
                                        setState(() {});
                                      });
                                    },
                                    color: Bw.lightBlue,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5)),
                                    // padding: const EdgeInsets.symmetric(
                                    //     horizontal: 60, vertical: 10),
                                    child: Text(
                                      'Add',
                                      style: TextConstants.bodyTextStyle4
                                          .copyWith(
                                              fontSize: 18,
                                              color: Bw.pureWhite),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Card(
                child: Container(
              color: Colors.transparent,
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.235 * screenWidth
                  : 0.05 * screenWidth,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 1),
                    child: ListTile(
                      leading: deleteMode == true
                          ? Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: InkWell(
                                onTap: () => PopupMenuWidget.showPopupMenu(
                                    context, (String title) {
                                  switch (title) {
                                    case 'Delete':
                                      if (deleteMode == true) {
                                        final deleteSelected =
                                            deleteCheckboxStatus
                                                .where((e) => e == true);
                                        if (deleteSelected.isEmpty) {
                                          setState(() {
                                            deleteMode = !deleteMode;
                                          });
                                          Get.back();
                                          return;
                                        }

                                        Get.back();
                                        return deleteDialog(context, () {
                                          Constants
                                              .inspection
                                              .dependencies![currentIndex]
                                              .areas = (Constants
                                                      .inspection
                                                      .dependencies![
                                                          currentIndex]
                                                      .areas ??
                                                  [])
                                              .where((e) {
                                            final index = Constants
                                                .inspection
                                                .dependencies![currentIndex]
                                                .areas!
                                                .indexOf(e);
                                            if (deleteCheckboxStatus[index]) {
                                              updateDependencyType(
                                                  Constants
                                                      .inspection
                                                      .dependencies![
                                                          currentIndex]
                                                      .areas![index]
                                                      .type!,
                                                  type: Constants
                                                      .inspection
                                                      .dependencies![
                                                          currentIndex]
                                                      .type!);
                                              return false;
                                            } else {
                                              return true;
                                            }
                                          }).toList();

                                          updateCheckboxList();
                                          Constants.myLocalDB.put(
                                              Constants.currentInspectionId,
                                              Constants.inspection.toJson());
                                          setState(() {
                                            deleteMode = !deleteMode;
                                          });
                                        });
                                      } else {
                                        setState(() {
                                          deleteMode = !deleteMode;
                                        });
                                      }
                                      Get.back();
                                      break;
                                    case 'Duplicate':
                                      final deleteSelected =
                                          deleteCheckboxStatus
                                              .where((e) => e == true)
                                              .toList();
                                      if (deleteSelected.isEmpty) {
                                        setState(() {
                                          deleteMode = !deleteMode;
                                        });
                                        Get.back();
                                        return;
                                      }
                                      Constants
                                          .inspection
                                          .dependencies![currentIndex]
                                          .areas = (Constants
                                                  .inspection
                                                  .dependencies![currentIndex]
                                                  .areas ??
                                              [])
                                          .expand((e) {
                                        int index = Constants.inspection
                                            .dependencies![currentIndex].areas!
                                            .indexOf(e);
                                        if (deleteCheckboxStatus[index]) {
                                          updateDependencyType(
                                              Constants
                                                  .inspection
                                                  .dependencies![currentIndex]
                                                  .areas![index]
                                                  .type!,
                                              type: Constants
                                                  .inspection
                                                  .dependencies![currentIndex]
                                                  .type!,
                                              isRemove: false);
                                          final newElement = dep_model.Areas(
                                              name:
                                                  '${Constants.inspection.dependencies![currentIndex].areas![index].name!} .',
                                              type: Constants
                                                  .inspection
                                                  .dependencies![currentIndex]
                                                  .areas![index]
                                                  .type!);
                                          return [e, newElement];
                                        } else {
                                          return [e];
                                        }
                                      }).toList();

                                      updateCheckboxList();

                                      Constants.myLocalDB.put(
                                          Constants.currentInspectionId,
                                          Constants.inspection.toJson());

                                      setState(() {
                                        deleteMode = !deleteMode;
                                      });
                                      Get.back();
                                      break;
                                  }
                                }, left: screenWidth * 0.78,top: screenHeight * 0.14),
                                child: const Icon(
                                  Icons.more_vert_outlined,
                                  color: Bw.pureWhite,
                                  size: 15,
                                ),
                              ),
                            )
                          : null,
                      tileColor: Bw.deepBlue,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(7))),
                      contentPadding: EdgeInsetsDirectional.symmetric(
                          horizontal: 0.02 * screenWidth,
                          vertical: -0.2 * screenHeight),
                      visualDensity: const VisualDensity(
                        horizontal: 0,
                        vertical: -4,
                      ),
                      title: Text(
                        "Items".trr,
                        style: TextConstants.headingTextStyle3.copyWith(
                            fontSize: 0.018 * screenWidth,
                            color: AppColors.white),
                      ),
                      trailing: InkWell(
                        onTap: () {
                          if (deleteMode == true) {
                            final deleteSelected =
                                deleteCheckboxStatus.where((e) => e == true);
                            if (deleteSelected.isEmpty) {
                              setState(() {
                                deleteMode = !deleteMode;
                              });
                              return;
                            }
                            deleteDialog(context, () {
                              deleteCheckboxStatus.map((e) {
                                int index = deleteCheckboxStatus.indexOf(e);
                                Debug("dep_index", index);
                                if (deleteCheckboxStatus[index]) {
                                  updateDependencyType(
                                      Constants
                                          .inspection
                                          .dependencies![currentIndex]
                                          .areas![index]
                                          .type!,
                                      type: (Constants
                                              .inspection
                                              .dependencies?[currentIndex]
                                              .name) ??
                                          '');
                                  Constants.inspection
                                      .dependencies?[currentIndex].areas
                                      ?.removeAt(index);
                                }
                              }).toList();

                              updateCheckboxList();

                              Constants.myLocalDB.put(
                                  Constants.currentInspectionId,
                                  Constants.inspection.toJson());
                              setState(() {
                                deleteMode = !deleteMode;
                              });
                            });
                          } else {
                            setState(() {
                              deleteMode = !deleteMode;
                            });
                          }
                        },
                        child: deleteMode
                            ? const Padding(
                                padding: EdgeInsets.all(6.0),
                                child: Icon(
                                  Icons.check_outlined,
                                  color: Bw.pureWhite,
                                  size: 15,
                                ),
                              )
                            : const Padding(
                                padding: EdgeInsets.all(6.0),
                                child: Icon(
                                  Icons.edit,
                                  color: Bw.pureWhite,
                                  size: 15,
                                ),
                              ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ReorderableListView(
                        physics: const ClampingScrollPhysics(),
                        shrinkWrap: true,
                        children: [
                          for (int i = 0;
                              i <
                                  (Constants
                                              .inspection
                                              .dependencies?[currentIndex]
                                              .areas ??
                                          [])
                                      .length;
                              i++)
                            Column(
                              key: ValueKey(i),
                              children: [
                                InkWell(
                                  onTap: () {
                                    nextScreen(
                                        context,
                                        areas.Areas(
                                            dependencyCurrentIndex:
                                                currentIndex,
                                            areaCurrentIndex: i));
                                  },
                                  child: SizedBox(
                                    height: 40,
                                    child: Row(
                                      children: <Widget>[
                                        deleteMode
                                            ? Checkbox(
                                                activeColor: Bw.lightBlue,
                                                value: deleteCheckboxStatus[i],
                                                onChanged: (bool? newValue) =>
                                                    setState(() {
                                                  deleteCheckboxStatus[i] =
                                                      newValue ?? false;
                                                }),
                                              )
                                            : const SizedBox(
                                                width: 20,
                                                height: 50,
                                              ),
                                        Expanded(
                                            child: futureText(
                                          Constants
                                                  .inspection
                                                  .dependencies?[currentIndex]
                                                  .areas?[i]
                                                  .name ??
                                              '',
                                          style: TextConstants
                                              .subheadingTextStyle1
                                              .copyWith(
                                                  fontWeight: FontWeight.w700,
                                                  color: Bw.lightBlue,
                                                  fontSize:
                                                      0.013 * screenWidth),
                                        )),
                                        deleteMode
                                            ? InkWell(
                                                onTap: () {
                                                  showDialog(
                                                      context: context,
                                                      builder: (context) =>
                                                          EditDialog(
                                                              type: 'area',
                                                              value: Constants
                                                                      .inspection
                                                                      .dependencies?[
                                                                          currentIndex]
                                                                      .areas?[i]
                                                                      .name ??
                                                                  '',
                                                              onSave: (String
                                                                  updatedValue) {
                                                                setState(() {
                                                                  Characteristics
                                                                      newCharacteristic =
                                                                      Characteristics
                                                                          .fromJson({
                                                                    'name':
                                                                        updatedValue
                                                                  });
                                                                  Constants
                                                                      .inspection
                                                                      .dependencies?[
                                                                          currentIndex]
                                                                      .areas?[Constants
                                                                          .inspection
                                                                          .dependencies![
                                                                              currentIndex]
                                                                          .areas!
                                                                          .indexWhere((element) =>
                                                                              element.name ==
                                                                              Constants.inspection.dependencies?[currentIndex].areas?[i].name)]
                                                                      .name = updatedValue;

                                                                  Constants.myLocalDB.put(
                                                                      Constants
                                                                          .currentInspectionId,
                                                                      Constants
                                                                          .inspection
                                                                          .toJson());
                                                                  deleteMode =
                                                                      false;
                                                                });

                                                                popScreen(
                                                                    context);
                                                              }));
                                                },
                                                child: const Icon(
                                                  Icons.edit_outlined,
                                                  size: 20,
                                                ),
                                              )
                                            : Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 20.0),
                                                child: Icon(
                                                  Icons.arrow_forward_ios,
                                                  size: 0.015 * screenWidth,
                                                  color: Bw.lightBlue,
                                                ),
                                              ),
                                      ],
                                    ),
                                  ),
                                ),

                                //
                                // GestureDetector(
                                //   onLongPress: () {
                                //     showDialog(
                                //         context: context,
                                //         builder: (context) => EditDialog(
                                //             type: 'area',
                                //             value: Constants
                                //                     .inspection
                                //                     .dependencies?[
                                //                         currentIndex]
                                //                     .areas?[i]
                                //                     .name ??
                                //                 '',
                                //             onSave: (String updatedValue) {
                                //               setState(() {
                                //                 Characteristics
                                //                     newCharacteristic =
                                //                     Characteristics.fromJson({
                                //                   'name': updatedValue
                                //                 });
                                //                 Constants
                                //                     .inspection
                                //                     .dependencies?[
                                //                         currentIndex]
                                //                     .areas?[Constants
                                //                         .inspection
                                //                         .dependencies![
                                //                             currentIndex]
                                //                         .areas!
                                //                         .indexWhere((element) =>
                                //                             element.name ==
                                //                             Constants
                                //                                 .inspection
                                //                                 .dependencies?[
                                //                                     currentIndex]
                                //                                 .areas?[i]
                                //                                 .name)]
                                //                     .name = updatedValue;
                                //
                                //                 Constants.myLocalDB.put(
                                //                     Constants
                                //                         .currentInspectionId,
                                //                     Constants.inspection
                                //                         .toJson());
                                //               });
                                //
                                //               popScreen(context);
                                //             }));
                                //   },
                                //   onTap: () {
                                //     nextScreen(
                                //         context,
                                //         areas.Areas(
                                //             dependencyCurrentIndex:
                                //                 currentIndex,
                                //             areaCurrentIndex: i));
                                //   },
                                //   child: Container(
                                //     margin: const EdgeInsets.all(10),
                                //     decoration: const BoxDecoration(
                                //         // color: i == currentIndex
                                //         //     ? Bw.lightBlue
                                //         //     : Colors.transparent,
                                //         borderRadius: BorderRadius.all(
                                //             Radius.circular(7))),
                                //     child: ListTile(
                                //       minTileHeight: 10,
                                //       visualDensity: const VisualDensity(
                                //         horizontal: 0,
                                //         vertical: -4,
                                //       ),
                                //       title: Text(
                                //         Constants
                                //                 .inspection
                                //                 .dependencies?[currentIndex]
                                //                 .areas?[i]
                                //                 .name ??
                                //             '',
                                //         style: TextConstants
                                //             .subheadingTextStyle1
                                //             .copyWith(
                                //                 color: Bw.lightBlue,
                                //                 fontSize: 0.015 * screenWidth,
                                //                 fontWeight: FontWeight.w700),
                                //       ),
                                //       trailing: Icon(
                                //         Icons.arrow_forward_ios,
                                //         size: 0.015 * screenWidth,
                                //         color: Bw.lightBlue,
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                //

                                if (i + 1 !=
                                    (Constants
                                                .inspection
                                                .dependencies?[currentIndex]
                                                .areas ??
                                            [])
                                        .length)
                                  Divider(
                                    color: Colors.grey[350],
                                    height: 0,
                                  ),
                              ],
                            ),
                        ],
                        onReorder: (int oldIndex, int newIndex) {
                          setState(() {
                            if (oldIndex < newIndex) {
                              newIndex -= 1;
                            }
                            final item = Constants
                                .inspection.dependencies?[currentIndex].areas
                                ?.removeAt(oldIndex);

                            if (item != null) {
                              Constants
                                  .inspection.dependencies?[currentIndex].areas
                                  ?.insert(newIndex, item);
                            }
                            updateCheckboxList();
                            Constants.myLocalDB.put(
                                Constants.currentInspectionId,
                                Constants.inspection.toJson());
                          });
                        }),
                  ),
                ],
              ),
            ))
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        height: 40,
        width: 40,
        child: FloatingActionButton(
          onPressed: () {
            //updateDependencyType("Floor",type: "Kitchen");
            nextScreen(
                context,
                AddNew(
                    callback: callbackFunction,
                    title:
                        Constants.inspection.dependencies?[currentIndex].name ??
                            '',
                    parentId:
                        Constants.inspection.dependencies?[currentIndex].id,
                    currentIndex: currentIndex));

            // showDialog(
            //     context: context,
            //     builder: (context) {
            //       return AddAreaDialog(
            //           callback: () {
            //             setState(() {});
            //             Get.back();
            //           },
            //           dependencyCurrentIndex: currentIndex);
            //     });
          },
          backgroundColor: Bw.lightBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.0),
          ),
          child: const Icon(
            size: 35,
            Icons.add,
            color: Bw.pureWhite,
          ), // Set the desired color
        ),
      ),
    );
  }
}
