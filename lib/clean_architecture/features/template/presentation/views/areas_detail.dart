import 'dart:convert';
import 'dart:io';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/component/camera/imagepreview.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/model/dependenciesModel/characteristics_model.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/pages/tabPages/view_gallery.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/dependencies/areas/add_characteristics.dart';
import 'package:fabioo/widgets/dependencies/areas/add_non_conformities.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/theme/color.dart';

class AreasDetail extends StatefulWidget {
  final int dependencyCurrentIndex, areaCurrentIndex;
  const AreasDetail(
      {super.key,
      required this.dependencyCurrentIndex,
      required this.areaCurrentIndex});

  @override
  State<AreasDetail> createState() => _AreasState();
}

class _AreasState extends State<AreasDetail> with TickerProviderStateMixin {
  late int dependencyCurrentIndex, areaCurrentIndex;
  int tabIndex = 0;
  late TabController tabController;
  TextEditingController cameraDescriptionController = TextEditingController();
  TextEditingController nonConformitiesDescriptionController =
      TextEditingController();
  TextEditingController nameController = TextEditingController();
  List<String> selectedItems = [];
  String? selectedItem;
  String? selectedRadioValue;
  List<Characteristics> characteristics = [];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    tabController.addListener(() {
      tabIndex = tabController.index;
      setState(() {});
    });
    dependencyCurrentIndex = widget.dependencyCurrentIndex;
    areaCurrentIndex = widget.areaCurrentIndex;
    initializeAreaCondition();
    initializeControllers();
    characteristics = Constants.template.dependencies?[dependencyCurrentIndex]
            .areas?[areaCurrentIndex].characteristics ??
        [];
  }

  initializeAreaCondition() {
    if (Constants.template.dependencies?[dependencyCurrentIndex]
            .areas?[areaCurrentIndex].condition !=
        null) {
      selectedItem = Constants.template.dependencies?[dependencyCurrentIndex]
          .areas?[areaCurrentIndex].condition;
      selectedRadioValue = Constants
          .template
          .dependencies?[dependencyCurrentIndex]
          .areas?[areaCurrentIndex]
          .condition;
    } else {
      selectedRadioValue = null;
      selectedItem = null;
    }
  }

  initializeControllers() {
    cameraDescriptionController.clear();
    if (Constants.template.dependencies?[dependencyCurrentIndex]
            .areas?[areaCurrentIndex].description !=
        null) {
      cameraDescriptionController = TextEditingController(
          text: Constants.template.dependencies?[dependencyCurrentIndex]
              .areas?[areaCurrentIndex].description);
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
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
                          (Constants
                                      .template
                                      .dependencies?[dependencyCurrentIndex]
                                      .areas ??
                                  [])
                              .length;
                      i++)
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            areaCurrentIndex = i;
                            initializeAreaCondition();
                            initializeControllers();
                            setState(() {});
                          },
                          child: ListTile(
                            visualDensity: const VisualDensity(
                              horizontal: 0,
                              vertical: -4,
                            ),
                            title: Text(
                              Constants
                                      .template
                                      .dependencies?[dependencyCurrentIndex]
                                      .areas?[i]
                                      .name ??
                                  '',
                              style: TextConstants.subheadingTextStyle1
                                  .copyWith(
                                      color: i == areaCurrentIndex
                                          ? AppColors.primary
                                          : AppColors.white,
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
                            (Constants
                                        .template
                                        .dependencies?[dependencyCurrentIndex]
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
                            onPressed: () {},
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
                      labelColor: AppColors.primary,
                      indicatorColor: AppColors.primary,
                      labelPadding: EdgeInsets.zero,
                      padding: EdgeInsets.zero,
                      labelStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                      unselectedLabelStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w400),
                      tabs: [
                        // const Tab(
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.center,
                        //     // mainAxisSize: MainAxisSize.min,
                        //     children: [
                        //       Icon(
                        //         Icons.camera_alt,
                        //         size: 25,
                        //       ),
                        //       SizedBox(width: 5),
                        //       Text('Camera'),
                        //     ],
                        //   ),
                        // ),
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              tabIndex == 1
                                  ? Image.asset(
                                      "assets/characteristics_selected.png",
                                      scale: 2.2,
                                    )
                                  : Image.asset(
                                      "assets/characteristics_unselected.png",
                                      scale: 2.2,
                                    ),
                              const SizedBox(width: 5),
                              const Text('Characteristics'),
                            ],
                          ),
                        ),
                        // Tab(
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.center,
                        //     children: [
                        //       tabIndex == 2
                        //           ? Image.asset(
                        //               "assets/non_conformities_selected.png",
                        //               scale: 2.2,
                        //             )
                        //           : Image.asset(
                        //               "assets/non_conformities_unselected.png",
                        //               scale: 2.2,
                        //             ),
                        //       const SizedBox(width: 5),
                        //       const Text('Non-Conformities'),
                        //     ],
                        //   ),
                        // ),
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
                            // SingleChildScrollView(
                            //   child: Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            //       Text(
                            //         'Description',
                            //         style: TextConstants.headingTextStyle1
                            //             .copyWith(
                            //           fontSize: 0.015 * screenWidth,
                            //         ),
                            //       ),
                            //       const SizedBox(height: 10),
                            //       TextFormField(
                            //         controller: cameraDescriptionController,
                            //         cursorColor: Colors.black,
                            //         minLines: 4,
                            //         maxLines: 4,
                            //         onChanged: (val) {
                            //           Constants
                            //               .template
                            //               .dependencies?[dependencyCurrentIndex]
                            //               .areas?[areaCurrentIndex]
                            //               .description = val;
                            //           Constants.myLocalDB.put(
                            //               Constants.currentTemplateId,
                            //               Constants.template.toJson());
                            //         },
                            //         decoration: InputDecoration(
                            //           hintText: 'Write Description',
                            //           hintStyle: TextStyle(
                            //             fontSize: 0.015 * screenWidth,
                            //             fontWeight: FontWeight.w400,
                            //             color: Colors.black.withOpacity(0.3),
                            //           ),
                            //           contentPadding:
                            //               const EdgeInsets.symmetric(
                            //                   horizontal: 10),
                            //           enabledBorder: OutlineInputBorder(
                            //               borderRadius:
                            //                   BorderRadius.circular(5),
                            //               borderSide: const BorderSide(
                            //                   width: 0.5,
                            //                   color: Color.fromRGBO(
                            //                       166, 166, 166, 1))),
                            //           focusedBorder: OutlineInputBorder(
                            //               borderRadius:
                            //                   BorderRadius.circular(5),
                            //               borderSide: const BorderSide(
                            //                   width: 0.5,
                            //                   color: Color.fromRGBO(
                            //                       166, 166, 166, 1))),
                            //         ),
                            //       ),
                            //       const SizedBox(height: 10),
                            //       SingleChildScrollView(
                            //         scrollDirection: Axis.horizontal,
                            //         child: Row(
                            //           children: <Widget>[
                            //             CameraModule(
                            //               tabName: 'AreaCamera',
                            //               dependencyCurrentIndex:
                            //                   dependencyCurrentIndex,
                            //               areaCurrentIndex: areaCurrentIndex,
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //       const SizedBox(height: 20),
                            //     ],
                            //   ),
                            // ),

                            Column(
                              children: [
                                characteristics.isNotEmpty
                                    ? Flexible(
                                        child: Container(
                                          // color: const Color.fromARGB(
                                          //     37, 255, 235, 59),
                                          width: screenHeight * 0.50,
                                          height: screenWidth * 0.22,
                                          child: ListView.builder(
                                              shrinkWrap: true,
                                              itemCount: characteristics.length,
                                              itemBuilder:
                                                  (BuildContext context,
                                                      int index) {
                                                Characteristics characteristic =
                                                    characteristics[index];
                                                return Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 10),
                                                    child: Text(
                                                        characteristic.name!));
                                              }),
                                        ),
                                      )
                                    : Expanded(
                                        child: Center(
                                          child: Text(
                                            'No Data Available'.trr,
                                            style: TextConstants
                                                .headingTextStyle1
                                                .copyWith(
                                                    fontSize: 34,
                                                    color: const Color.fromRGBO(
                                                        35, 35, 35, 0.2)),
                                          ),
                                        ),
                                      ),
                                MaterialButton(
                                  onPressed: () {
                                    String dependencyName = Constants
                                            .inspection
                                            .dependencies?[
                                                dependencyCurrentIndex]
                                            .name ??
                                        '';
                                    String areaName = Constants
                                            .inspection
                                            .dependencies?[
                                                dependencyCurrentIndex]
                                            .areas?[areaCurrentIndex]
                                            .name ??
                                        '';
                                    showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                              scrollable: true,
                                              surfaceTintColor: Colors.white,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              content: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Enter characteristics name',
                                                    style: setTextStyle(
                                                        14, FontWeight.w500),
                                                  ),
                                                  const SizedBox(height: 10),
                                                  SizedBox(
                                                    width: 260,
                                                    child: TextFormField(
                                                      controller:
                                                          nameController,
                                                      cursorColor: Colors.black,
                                                      decoration:
                                                          InputDecoration(
                                                        hintText: 'Enter',
                                                        hintStyle: setTextStyle(
                                                          16,
                                                          FontWeight.w400,
                                                          Colors.black
                                                              .withOpacity(0.3),
                                                        ),
                                                        contentPadding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 10),
                                                        enabledBorder: OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5),
                                                            borderSide:
                                                                const BorderSide(
                                                                    width: 0.5,
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            166,
                                                                            166,
                                                                            166,
                                                                            1))),
                                                        focusedBorder: OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5),
                                                            borderSide:
                                                                const BorderSide(
                                                                    width: 0.5,
                                                                    color: Color
                                                                        .fromRGBO(
                                                                            166,
                                                                            166,
                                                                            166,
                                                                            1))),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 10),
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional
                                                            .centerEnd,
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        setState(() {
                                                          Characteristics
                                                              newCharacteristic =
                                                              Characteristics
                                                                  .fromJson({
                                                            'name':
                                                                nameController
                                                                    .text
                                                          });
                                                          characteristics.add(
                                                              newCharacteristic);
                                                          Constants
                                                                  .template
                                                                  .dependencies?[
                                                                      dependencyCurrentIndex]
                                                                  .areas?[
                                                                      areaCurrentIndex]
                                                                  .characteristics =
                                                              characteristics;

                                                          Constants.myLocalDB.put(
                                                              Constants
                                                                  .currentTemplateId,
                                                              Constants.template
                                                                  .toJson());
                                                        });

                                                        popScreen(context);
                                                      },
                                                      child: Text(
                                                        'Save',
                                                        style: setTextStyle(
                                                            15,
                                                            FontWeight.w700,
                                                            AppColors.primary),
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            )).whenComplete(() {
                                      nameController.clear();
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
                                const SizedBox(height: 10)
                              ],
                            ),

                            // Stack(
                            //   children: [
                            //     SingleChildScrollView(
                            //       child: Column(
                            //         children: [
                            //           if ((Constants
                            //                       .template
                            //                       .dependencies?[
                            //                           dependencyCurrentIndex]
                            //                       .areas?[areaCurrentIndex]
                            //                       .nonConformities ??
                            //                   [])
                            //               .isEmpty)
                            //             Center(
                            //               child: Text(
                            //                 'No Data Available',
                            //                 style: TextConstants
                            //                     .headingTextStyle1
                            //                     .copyWith(
                            //                         fontSize: 34,
                            //                         color: const Color.fromRGBO(
                            //                             35, 35, 35, 0.2)),
                            //               ),
                            //             )
                            //           else
                            //             for (NonConformities item in Constants
                            //                 .template
                            //                 .dependencies![
                            //                     dependencyCurrentIndex]
                            //                 .areas![areaCurrentIndex]
                            //                 .nonConformities!)
                            //               Padding(
                            //                 padding: const EdgeInsets.only(
                            //                     bottom: 10),
                            //                 child: Container(
                            //                   decoration: BoxDecoration(
                            //                       color: const Color.fromRGBO(
                            //                           166, 166, 166, 0.1),
                            //                       border: Border.all(
                            //                           color:
                            //                               Colors.transparent)),
                            //                   padding: const EdgeInsets.all(5),
                            //                   child: Row(
                            //                     crossAxisAlignment:
                            //                         CrossAxisAlignment.start,
                            //                     children: [
                            //                       if ((item.dependenciesConformitiesPhotos ??
                            //                               [])
                            //                           .isNotEmpty)
                            //                         Row(
                            //                           children: [
                            //                             SizedBox(
                            //                               width: 70,
                            //                               height: 70,
                            //                               child: item
                            //                                       .dependenciesConformitiesPhotos![
                            //                                           0]
                            //                                       .endsWith(
                            //                                           '.mp4')
                            //                                   ? GestureDetector(
                            //                                       onTap: () {
                            //                                         Navigator
                            //                                             .push(
                            //                                           context,
                            //                                           MaterialPageRoute(
                            //                                             builder:
                            //                                                 (context) =>
                            //                                                     VideoPlayerWidget(
                            //                                               videoPath:
                            //                                                   item.dependenciesConformitiesPhotos![0],
                            //                                             ),
                            //                                           ),
                            //                                         );
                            //                                       },
                            //                                       child: Stack(
                            //                                         children: [
                            //                                           VideoPlayerWidget(
                            //                                             videoPath:
                            //                                                 item.dependenciesConformitiesPhotos![0],
                            //                                             aspectRatio:
                            //                                                 1.0,
                            //                                           ),
                            //                                           const Center(
                            //                                             child:
                            //                                                 Icon(
                            //                                               Icons
                            //                                                   .play_arrow,
                            //                                               size:
                            //                                                   50,
                            //                                               color:
                            //                                                   Colors.white,
                            //                                             ),
                            //                                           ),
                            //                                         ],
                            //                                       ),
                            //                                     )
                            //                                   : GestureDetector(
                            //                                       onTap: () {
                            //                                         Navigator
                            //                                             .push(
                            //                                           context,
                            //                                           MaterialPageRoute(
                            //                                             builder:
                            //                                                 (context) =>
                            //                                                     ImagePreview(
                            //                                               imagePath:
                            //                                                   item.dependenciesConformitiesPhotos![0],
                            //                                             ),
                            //                                           ),
                            //                                         );
                            //                                       },
                            //                                       child: Image
                            //                                           .file(
                            //                                         File(item
                            //                                             .dependenciesConformitiesPhotos![0]),
                            //                                         fit: BoxFit
                            //                                             .cover,
                            //                                       ),
                            //                                     ),
                            //                             ),
                            //                             const SizedBox(
                            //                                 width: 5),
                            //                           ],
                            //                         ),
                            //                       if ((item.dependenciesConformitiesPhotos ??
                            //                                   [])
                            //                               .length ==
                            //                           2)
                            //                         SizedBox(
                            //                           width: 70,
                            //                           height: 70,
                            //                           child: item
                            //                                   .dependenciesConformitiesPhotos![
                            //                                       1]
                            //                                   .endsWith('.mp4')
                            //                               ? GestureDetector(
                            //                                   onTap: () {
                            //                                     Navigator.push(
                            //                                       context,
                            //                                       MaterialPageRoute(
                            //                                         builder:
                            //                                             (context) =>
                            //                                                 VideoPlayerWidget(
                            //                                           videoPath:
                            //                                               item.dependenciesConformitiesPhotos![
                            //                                                   1],
                            //                                         ),
                            //                                       ),
                            //                                     );
                            //                                   },
                            //                                   child: Stack(
                            //                                     children: [
                            //                                       VideoPlayerWidget(
                            //                                         videoPath:
                            //                                             item.dependenciesConformitiesPhotos![
                            //                                                 1],
                            //                                         aspectRatio:
                            //                                             1.0,
                            //                                       ),
                            //                                       const Center(
                            //                                         child: Icon(
                            //                                           Icons
                            //                                               .play_arrow,
                            //                                           size: 50,
                            //                                           color: Colors
                            //                                               .white,
                            //                                         ),
                            //                                       ),
                            //                                     ],
                            //                                   ),
                            //                                 )
                            //                               : GestureDetector(
                            //                                   onTap: () {
                            //                                     Navigator.push(
                            //                                       context,
                            //                                       MaterialPageRoute(
                            //                                         builder:
                            //                                             (context) =>
                            //                                                 ImagePreview(
                            //                                           imagePath:
                            //                                               item.dependenciesConformitiesPhotos![
                            //                                                   1],
                            //                                         ),
                            //                                       ),
                            //                                     );
                            //                                   },
                            //                                   child: Image.file(
                            //                                     File(item
                            //                                         .dependenciesConformitiesPhotos![1]),
                            //                                     fit: BoxFit
                            //                                         .cover,
                            //                                   ),
                            //                                 ),
                            //                         )
                            //                       else if ((item.dependenciesConformitiesPhotos ??
                            //                                   [])
                            //                               .length >
                            //                           2)
                            //                         GestureDetector(
                            //                           onTap: () {
                            //                             nextScreen(
                            //                                 context,
                            //                                 ViewGallery(
                            //                                     galleryPaths: item
                            //                                         .dependenciesConformitiesPhotos!));
                            //                           },
                            //                           child: Stack(
                            //                             alignment:
                            //                                 Alignment.center,
                            //                             children: [
                            //                               SizedBox(
                            //                                 width: 70,
                            //                                 height: 70,
                            //                                 child: Opacity(
                            //                                   opacity: 0.3,
                            //                                   child: item
                            //                                           .dependenciesConformitiesPhotos![
                            //                                               1]
                            //                                           .endsWith(
                            //                                               '.mp4')
                            //                                       ? Stack(
                            //                                           children: [
                            //                                             VideoPlayerWidget(
                            //                                               videoPath:
                            //                                                   item.dependenciesConformitiesPhotos![1],
                            //                                               aspectRatio:
                            //                                                   1.0,
                            //                                             ),
                            //                                             const Center(
                            //                                               child:
                            //                                                   Icon(
                            //                                                 Icons.play_arrow,
                            //                                                 size:
                            //                                                     50,
                            //                                                 color:
                            //                                                     Colors.white,
                            //                                               ),
                            //                                             ),
                            //                                           ],
                            //                                         )
                            //                                       : Image.file(
                            //                                           File(item
                            //                                               .dependenciesConformitiesPhotos![1]),
                            //                                           fit: BoxFit
                            //                                               .cover,
                            //                                         ),
                            //                                 ),
                            //                               ),
                            //                               Text(
                            //                                 '+ ${(item.dependenciesConformitiesPhotos ?? []).length - 1}',
                            //                                 style: setTextStyle(
                            //                                     22,
                            //                                     FontWeight
                            //                                         .w700),
                            //                               )
                            //                             ],
                            //                           ),
                            //                         ),
                            //                       Flexible(
                            //                         child: Padding(
                            //                           padding: const EdgeInsets
                            //                               .symmetric(
                            //                               horizontal: 5),
                            //                           child: Text(
                            //                             item.description ?? '',
                            //                             style: setTextStyle(
                            //                                 screenWidth * 0.018,
                            //                                 FontWeight.w400),
                            //                             maxLines: 4,
                            //                             overflow: TextOverflow
                            //                                 .ellipsis,
                            //                           ),
                            //                         ),
                            //                       )
                            //                     ],
                            //                   ),
                            //                 ),
                            //               ),
                            //         ],
                            //       ),
                            //     ),
                            //     Positioned(
                            //       bottom: 10,
                            //       left: 125,
                            //       right: 125,
                            //       child: MaterialButton(
                            //         onPressed: () {
                            //           showDialog(
                            //               context: context,
                            //               builder: (context) {
                            //                 return AddNonConformities(
                            //                   dependencyCurrentIndex:
                            //                       dependencyCurrentIndex,
                            //                   areaCurrentIndex:
                            //                       areaCurrentIndex,
                            //                 );
                            //               }).whenComplete(() {
                            //             setState(() {});
                            //           });
                            //         },
                            //         color: AppColors.primary,
                            //         elevation: 0,
                            //         shape: RoundedRectangleBorder(
                            //             borderRadius: BorderRadius.circular(5)),
                            //         padding: const EdgeInsets.symmetric(
                            //             horizontal: 60, vertical: 10),
                            //         child: Text(
                            //           'Add',
                            //           style: TextConstants.bodyTextStyle4
                            //               .copyWith(fontSize: 18),
                            //         ),
                            //       ),
                            //     ),
                            //   ],
                            // ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),

            // Container(
            //   color: AppColors.dependency,
            //   width: 193,
            //   height: 410,
            //   child: ListView(
            //     children: [
            //       ListTile(
            //         contentPadding: const EdgeInsetsDirectional.symmetric(
            //           horizontal: 12,
            //           vertical: -10,
            //         ),
            //         visualDensity: const VisualDensity(
            //           horizontal: 0,
            //           vertical: -4,
            //         ),
            //         title: const Padding(
            //           padding: EdgeInsets.only(left: 30),
            //           child: Center(
            //             child: Text(
            //               'House ',
            //               style: TextStyle(
            //                 color: Colors.white,
            //                 fontSize: 16,
            //                 fontWeight: FontWeight.w700,
            //               ),
            //             ),
            //           ),
            //         ),
            //         trailing: Image.asset(
            //           "assets/navigation.png",
            //           height: 32,
            //           width: 32,
            //         ),
            //       ),
            //       Divider(
            //         color: Colors.white.withOpacity(0.5),
            //         height: 0,
            //       ),
            //       buildItems('Good'),
            //       Divider(
            //         color: Colors.white.withOpacity(0.5),
            //         height: 0,
            //       ),
            //       buildItems('Regular'),
            //       Divider(
            //         color: Colors.white.withOpacity(0.5),
            //         height: 0,
            //       ),
            //       buildItems("Bad"),
            //       Divider(
            //         color: Colors.white.withOpacity(0.5),
            //         height: 0,
            //       ),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
      // floatingActionButton: SizedBox(
      //   height: 34,
      //   width: 34,
      //   child: FloatingActionButton(
      //     onPressed: () {},
      //     backgroundColor: AppColors.primary,
      //
      //     shape: RoundedRectangleBorder(
      //       borderRadius: BorderRadius.circular(100.0),
      //     ),
      //     child: const Icon(
      //       Icons.add,
      //     ), // Set the desired color
      //   ),
      // ),
    );
  }

  Widget buildItems(String item) {
    Color radioButtonColor;
    switch (item) {
      case 'Good':
        radioButtonColor = Colors.blue;
        break;
      case 'Regular':
        radioButtonColor = Colors.orange;
        break;
      case 'Bad':
        radioButtonColor = Colors.red;
        break;
      default:
        radioButtonColor = AppColors.primary;
    }

    return Theme(
      data: ThemeData(
        unselectedWidgetColor:
            radioButtonColor, // Outline color matches the radio button color when not selected
        radioTheme: RadioThemeData(
          fillColor: MaterialStateColor.resolveWith((states) {
            if (states.contains(MaterialState.selected)) {
              return radioButtonColor; // Color when selected
            } else if (item == 'Good') {
              return Colors.blue; // Pink color for unselected "New" option
            } else if (item == 'Regular') {
              return Colors.orange; // Pink color for unselected "New" option
            } else if (item == 'Bad') {
              return Colors.red; // Pink color for unselected "New" option
            }
            return Colors.white; // White color for other unselected options
          }),
        ),
      ),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedRadioValue = item; // Update the selected radio value
            selectedItem = item; // Update the selected item
            Constants.template.dependencies?[dependencyCurrentIndex]
                .areas?[areaCurrentIndex].condition = item;
            Constants.myLocalDB
                .put(Constants.currentTemplateId, Constants.template.toJson());
          });
        },
        child: Container(
          color: Colors.transparent,
          child: Row(
            children: [
              Radio<String>(
                value: item,
                groupValue:
                    selectedRadioValue, // Assign the selected radio value
                onChanged: (value) {
                  setState(() {
                    selectedRadioValue =
                        value; // Update the selected radio value
                    selectedItem = value; // Update the selected item
                    Constants.template.dependencies?[dependencyCurrentIndex]
                        .areas?[areaCurrentIndex].condition = value;
                  });
                  Constants.myLocalDB.put(
                      Constants.currentTemplateId, Constants.template.toJson());
                },
                activeColor: radioButtonColor, // Active color when selected
              ),
              Text(
                item,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.only(right: 20),
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 12,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
