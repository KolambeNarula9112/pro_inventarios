import 'dart:convert';
import 'dart:io';
import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/clean_architecture/features/dependency/edit_non_conformities.dart';
import 'package:fabioo/component/camera/imagepreview.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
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
import '../../../clean_architecture/core/utils/dialog.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';
import '../../../clean_architecture/core/utils/text.dart';
import '../../../component/attachment_view.dart';
import '../../../widgets/dependencies/areas/characteristics_additional_details.dart';
import '../../../widgets/dependencies/areas/characteristics_additional_details_kv.dart';

class Areas extends StatefulWidget {
  final int dependencyCurrentIndex, areaCurrentIndex;

  const Areas(
      {super.key,
      required this.dependencyCurrentIndex,
      required this.areaCurrentIndex});

  @override
  State<Areas> createState() => _AreasState();
}

class _AreasState extends State<Areas> with TickerProviderStateMixin {
  late int dependencyCurrentIndex, areaCurrentIndex;
  int tabIndex = 0;
  late TabController tabController;
  TextEditingController cameraDescriptionController = TextEditingController();
  TextEditingController nonConformitiesDescriptionController =
      TextEditingController();

  List<String> selectedItems = [];
  String? selectedItem;
  String? selectedRadioValue;
  List<Characteristics>? characteristics = [];

  callBack() {
    characteristics = Constants.inspection.dependencies?[dependencyCurrentIndex]
        .areas?[areaCurrentIndex].characteristics;
    setState(() {});
  }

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
    initCharacteristics();
    initCommonCharacteristics();
  }

  void initCommonCharacteristics() {
    final commonCharacteristics =
        Constants.myLocalDB.get(Constants.commonCharKey);
    final List<Characteristics> commonChar = [];
    if (commonCharacteristics != null) {
      final commonCharacteristicsJson = jsonDecode(commonCharacteristics);
      (commonCharacteristicsJson as List).map((e) {
        commonChar.add(Characteristics.fromJson(e));
      }).toList();
    }
    Constants.commonChar = commonChar;
  }

  initCharacteristics() {
    if (Constants.inspection.dependencies?[dependencyCurrentIndex]
            .areas?[areaCurrentIndex].characteristics !=
        null) {
      characteristics = Constants
          .inspection
          .dependencies?[dependencyCurrentIndex]
          .areas?[areaCurrentIndex]
          .characteristics;
    }
  }

  initializeAreaCondition() {
    if (Constants.inspection.dependencies?[dependencyCurrentIndex]
            .areas?[areaCurrentIndex].condition !=
        null) {
      selectedItem = Constants.inspection.dependencies?[dependencyCurrentIndex]
          .areas?[areaCurrentIndex].condition;
      selectedRadioValue = Constants
          .inspection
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
    if (Constants.inspection.dependencies?[dependencyCurrentIndex]
            .areas?[areaCurrentIndex].description !=
        null) {
      cameraDescriptionController = TextEditingController(
          text: Constants.inspection.dependencies?[dependencyCurrentIndex]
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Container(
                color: Colors.transparent,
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
                          'Items'.trr,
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
                        children: [
                          for (int i = 0;
                              i <
                                  (Constants
                                              .inspection
                                              .dependencies?[
                                                  dependencyCurrentIndex]
                                              .areas ??
                                          [])
                                      .length;
                              i++)
                            Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    areaCurrentIndex = i;
                                    initializeAreaCondition();
                                    initializeControllers();
                                    setState(() {});
                                  },
                                  child: Container(
                                      height: 30,
                                      margin: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                          color: i == areaCurrentIndex
                                              ? Bw.lightBlue
                                              : Colors.transparent,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(7))),
                                      child: Row(
                                        children: [
                                          const SizedBox(
                                            width: 20,
                                            height: 50,
                                          ),
                                          Expanded(
                                            child: futureText(
                                              Constants
                                                      .inspection
                                                      .dependencies?[
                                                          dependencyCurrentIndex]
                                                      .areas?[i]
                                                      .name ??
                                                  '',
                                              style: TextConstants
                                                  .subheadingTextStyle1
                                                  .copyWith(
                                                      color:
                                                          i == areaCurrentIndex
                                                              ? Bw.pureWhite
                                                              : Bw.lightBlue,
                                                      fontSize:
                                                          0.013 * screenWidth,
                                                      fontWeight:
                                                          FontWeight.w700),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                right: 20.0),
                                            child: Icon(
                                              weight: 5,
                                              Icons.arrow_forward_ios,
                                              size: 0.013 * screenWidth,
                                              color: i == areaCurrentIndex
                                                  ? Bw.pureWhite
                                                  : Bw.lightBlue,
                                            ),
                                          ),
                                        ],
                                      )

                                      //
                                      // ListTile(
                                      //   minTileHeight: 10,
                                      //   visualDensity: const VisualDensity(
                                      //     horizontal: 0,
                                      //     vertical: -4,
                                      //   ),
                                      //   title: Text(
                                      //     Constants
                                      //             .inspection
                                      //             .dependencies?[
                                      //                 dependencyCurrentIndex]
                                      //             .areas?[i]
                                      //             .name ??
                                      //         '',
                                      //     style: TextConstants
                                      //         .subheadingTextStyle1
                                      //         .copyWith(
                                      //             color: i == areaCurrentIndex
                                      //                 ? Bw.pureWhite
                                      //                 : Bw.lightBlue,
                                      //             fontSize: 0.013 * screenWidth,
                                      //             fontWeight: FontWeight.w700),
                                      //   ),
                                      //   trailing: Icon(
                                      //     weight: 5,
                                      //     Icons.arrow_forward_ios,
                                      //     size: 0.013 * screenWidth,
                                      //     color: i == areaCurrentIndex
                                      //         ? Bw.pureWhite
                                      //         : Bw.lightBlue,
                                      //   ),
                                      // ),
                                      //
                                      ),
                                ),
                                if (i + 1 !=
                                    (Constants
                                                .inspection
                                                .dependencies?[
                                                    dependencyCurrentIndex]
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
                      labelColor: AppColors.primary,
                      indicatorColor: AppColors.primary,
                      labelPadding: EdgeInsets.zero,
                      padding: EdgeInsets.zero,
                      labelStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                      unselectedLabelStyle: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w400),
                      tabs: [
                        const Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            // mainAxisSize: MainAxisSize.min,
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
                                      "assets/characteristics_selected.png",
                                      scale: 2.2,
                                    )
                                  : Image.asset(
                                      "assets/characteristics_unselected.png",
                                      scale: 2.2,
                                    ),
                              const SizedBox(width: 5),
                              const Text('Char.'),
                            ],
                          ),
                        ),
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              tabIndex == 2
                                  ? Image.asset(
                                      "assets/non_conformities_selected.png",
                                      scale: 2.2,
                                    )
                                  : Image.asset(
                                      "assets/non_conformities_unselected.png",
                                      scale: 2.2,
                                    ),
                              const SizedBox(width: 5),
                              const Text('Non-Conf.'),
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
                                    showCursor: true,
                                    readOnly: true,
                                    onTap: () {
                                      fullScreenKeyboard(context,
                                          cameraDescriptionController.text,
                                          (text) {
                                        cameraDescriptionController.text = text;
                                        Constants
                                            .inspection
                                            .dependencies?[
                                                dependencyCurrentIndex]
                                            .areas?[areaCurrentIndex]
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
                                              horizontal: 10),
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
                                  CameraModule(
                                    tabName: 'AreaCamera',
                                    dependencyCurrentIndex:
                                        dependencyCurrentIndex,
                                    areaCurrentIndex: areaCurrentIndex,
                                    parentWidth: screenWidth * 0.460,
                                    gridSize: 4,
                                  ),
                                  const SizedBox(height: 20),
                                ],
                              ),
                            ),
                            //
                            // Column(
                            //   children: [
                            //     characteristics!.isNotEmpty
                            //         ? Container(
                            //             padding: const EdgeInsets.only(
                            //                 right: 5, left: 5),
                            //             height: screenHeight * 0.47,
                            //             child: ListView.builder(
                            //                 shrinkWrap: true,
                            //                 itemCount: characteristics!.length,
                            //                 itemBuilder: (context, index) {
                            //                   return Row(
                            //                     mainAxisAlignment:
                            //                         MainAxisAlignment
                            //                             .spaceBetween,
                            //                     children: [
                            //                       Row(
                            //                         children: [
                            //                           const Icon(
                            //                             Icons.check,
                            //                             size: 15,
                            //                           ),
                            //                           const SizedBox(width: 5),
                            //                           Text(
                            //                             characteristics![index]
                            //                                 .name!,
                            //                             style: black14w500,
                            //                           )
                            //                         ],
                            //                       ),
                            //                       Text(
                            //                         characteristics![index]
                            //                             .value!,
                            //                         style: black14w200,
                            //                       )
                            //                     ],
                            //                   );
                            //                 }))
                            //         : Expanded(
                            //             child: Center(
                            //               child: Text(
                            //                 'No Data Available',
                            //                 style: TextConstants
                            //                     .headingTextStyle1
                            //                     .copyWith(
                            //                         fontSize: 34,
                            //                         color: const Color.fromRGBO(
                            //                             35, 35, 35, 0.2)),
                            //               ),
                            //             ),
                            //           ),
                            //     MaterialButton(
                            //       onPressed: () {
                            //         showDialog(
                            //           context: context,
                            //           builder: (context) {
                            //             return AddCharacteristics(
                            //               dependencyName: Constants
                            //                       .inspection
                            //                       .dependencies?[
                            //                           dependencyCurrentIndex]
                            //                       .name ??
                            //                   '',
                            //               areaName: Constants
                            //                       .inspection
                            //                       .dependencies?[
                            //                           dependencyCurrentIndex]
                            //                       .areas?[areaCurrentIndex]
                            //                       .name ??
                            //                   '',
                            //               dependencyCurrentIndex:
                            //                   widget.dependencyCurrentIndex,
                            //               areaCurrentIndex:
                            //                   widget.areaCurrentIndex,
                            //               callBack: () {
                            //                 characteristics = Constants
                            //                     .inspection
                            //                     .dependencies?[
                            //                         dependencyCurrentIndex]
                            //                     .areas?[areaCurrentIndex]
                            //                     .characteristics;
                            //                 setState(() {});
                            //               },
                            //             );
                            //           },
                            //         );
                            //       },
                            //       color: Bw.lightBlue,
                            //       elevation: 0,
                            //       shape: RoundedRectangleBorder(
                            //           borderRadius: BorderRadius.circular(5)),
                            //       // padding: const EdgeInsets.symmetric(
                            //       //     horizontal: 60, vertical: 10),
                            //       child: Text(
                            //         'Add',
                            //         style: TextConstants.bodyTextStyle4
                            //             .copyWith(
                            //                 fontSize: 18, color: Bw.pureWhite),
                            //       ),
                            //     ),
                            //     const SizedBox(height: 10)
                            //   ],
                            // ),
                            //

                            Stack(
                              children: [
                                SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      if (characteristics == null ||
                                          characteristics!.isEmpty)
                                        Padding(
                                          padding: EdgeInsets.only(
                                              top: screenHeight * 0.15),
                                          child: Center(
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
                                        for (Characteristics item in (Constants
                                                .inspection
                                                .dependencies?[
                                                    dependencyCurrentIndex]
                                                .areas?[areaCurrentIndex]
                                                .characteristics) ??
                                            [])
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 10),
                                            child: InkWell(
                                              onLongPress: () {
                                                // if (item.isCommon != null &&
                                                //     item.isCommon == true) {
                                                //   showDialog(
                                                //       context: context,
                                                //       builder: (context) {
                                                //         return CommonCharacteristicsAdditionalDetails(
                                                //           isEdit: true,
                                                //           indexOfCharacteristics:
                                                //               item.charMasterIndex!,
                                                //           dependencyCurrentIndex:
                                                //               widget
                                                //                   .dependencyCurrentIndex,
                                                //           areaCurrentIndex: widget
                                                //               .areaCurrentIndex,
                                                //           callBack: callBack,
                                                //         );
                                                //       });
                                                // } else
                                                if ((item.isCustom != null &&
                                                        item.isCustom ==
                                                            true) ||
                                                    (item.isCommon != null &&
                                                        item.isCommon ==
                                                            true)) {
                                                  showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return CharacteristicsAdditionalDetailsKv(
                                                            dependencyCurrentIndex:
                                                                widget
                                                                    .dependencyCurrentIndex,
                                                            areaCurrentIndex: widget
                                                                .areaCurrentIndex,
                                                            callBack: callBack,
                                                            initKey: item.name,
                                                            initValue:
                                                                item.value);
                                                      });
                                                } else if (item.isCustom !=
                                                        null &&
                                                    item.isCustom == false &&
                                                    item.charMasterIndex !=
                                                        null) {
                                                  showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return CharacteristicsAdditionalDetails(
                                                            isEdit: true,
                                                            indexOfCharacteristics:
                                                                item
                                                                    .charMasterIndex!,
                                                            dependencyCurrentIndex:
                                                                widget
                                                                    .dependencyCurrentIndex,
                                                            areaCurrentIndex: widget
                                                                .areaCurrentIndex,
                                                            callBack: callBack);
                                                      });
                                                }
                                                // Characteristics item1 =
                                                //     Characteristics(
                                                //         name: "test");
                                                // Debug(
                                                //     "char_item", item.toJson());
                                                // showDialog(
                                                //     context: context,
                                                //     builder: (context) {
                                                //       return EditNonConformities(
                                                //         nonConf: item,
                                                //         dependencyCurrentIndex:
                                                //         dependencyCurrentIndex,
                                                //         areaCurrentIndex:
                                                //         areaCurrentIndex,
                                                //       );
                                                //     }).whenComplete(() {
                                                //   setState(() {});
                                                // });
                                              },
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                      color:
                                                          const Color.fromRGBO(
                                                              166,
                                                              166,
                                                              166,
                                                              0.1),
                                                      border: Border.all(
                                                          color: Colors
                                                              .transparent)),
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          const Icon(
                                                            Icons.check,
                                                            size: 15,
                                                          ),
                                                          const SizedBox(
                                                              width: 5),
                                                          Text(
                                                            item.name!,
                                                            style: black14w500,
                                                          )
                                                        ],
                                                      ),
                                                      Row(children: [
                                                        Text(
                                                          item.value!,
                                                          style: black14w200,
                                                        ),
                                                        InkWell(
                                                          onTap: () {
                                                            deleteDialog(
                                                                context, () {
                                                              characteristics = (Constants
                                                                          .inspection
                                                                          .dependencies?[
                                                                              dependencyCurrentIndex]
                                                                          .areas?[
                                                                              areaCurrentIndex]
                                                                          .characteristics ??
                                                                      [])
                                                                  .where((e) =>
                                                                      e.id !=
                                                                      item.id)
                                                                  .toList();

                                                              Constants
                                                                  .inspection
                                                                  .dependencies?[
                                                                      dependencyCurrentIndex]
                                                                  .areas?[
                                                                      areaCurrentIndex]
                                                                  .characteristics = characteristics;

                                                              Constants.myLocalDB.put(
                                                                  Constants
                                                                      .currentTemplateId,
                                                                  Constants
                                                                      .inspection
                                                                      .toJson());

                                                              setState(() {});
                                                            });
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(5.0),
                                                            child: Image.asset(
                                                              height: 15,
                                                              width: 15,
                                                              "assets/delete.png",
                                                            ),
                                                          ),
                                                        )
                                                      ])
                                                    ],
                                                  )),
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
                                          return AddCharacteristics(
                                            dependencyName: Constants
                                                    .inspection
                                                    .dependencies?[
                                                        dependencyCurrentIndex]
                                                    .name ??
                                                '',
                                            areaName: Constants
                                                    .inspection
                                                    .dependencies?[
                                                        dependencyCurrentIndex]
                                                    .areas?[areaCurrentIndex]
                                                    .name ??
                                                '',
                                            dependencyCurrentIndex:
                                                widget.dependencyCurrentIndex,
                                            areaCurrentIndex: areaCurrentIndex,
                                            callBack: () {
                                              characteristics = Constants
                                                  .inspection
                                                  .dependencies?[
                                                      dependencyCurrentIndex]
                                                  .areas?[areaCurrentIndex]
                                                  .characteristics;
                                              setState(() {});
                                            },
                                          );
                                        },
                                      );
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
                                ),
                              ],
                            ),

                            Stack(
                              children: [
                                SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      if ((Constants
                                                  .inspection
                                                  .dependencies?[
                                                      dependencyCurrentIndex]
                                                  .areas?[areaCurrentIndex]
                                                  .nonConformities ??
                                              [])
                                          .isEmpty)
                                        Padding(
                                          padding: EdgeInsets.only(
                                              top: screenHeight * 0.15),
                                          child: Center(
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
                                            .dependencies![
                                                dependencyCurrentIndex]
                                            .areas![areaCurrentIndex]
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
                                                            dependencyCurrentIndex,
                                                        areaCurrentIndex:
                                                            areaCurrentIndex,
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
                                                                if (item.dependenciesConformitiesPhotos !=
                                                                    null) {
                                                                  item.dependenciesConformitiesPhotos!
                                                                      .map((e) {
                                                                    if (e.image !=
                                                                        null) {
                                                                      img.add(e
                                                                          .image!);
                                                                    }
                                                                  }).toList();
                                                                }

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
                                                          ),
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
                                                                              dependencyCurrentIndex]
                                                                          .areas?[
                                                                              areaCurrentIndex]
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
                                                                        dependencyCurrentIndex]
                                                                    .areas![
                                                                        areaCurrentIndex]
                                                                    .nonConformities =
                                                                nonConformities;
                                                          } else {
                                                            Constants
                                                                .inspection
                                                                .dependencies![
                                                                    dependencyCurrentIndex]
                                                                .areas![
                                                                    areaCurrentIndex]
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
                                                  dependencyCurrentIndex,
                                              areaCurrentIndex:
                                                  areaCurrentIndex,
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
                                ),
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
                child: ListView(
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
                          'Status ',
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
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildItems('New'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildItems('Good'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildItems('Regular'),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                    buildItems("Bad"),
                    Divider(
                      color: Colors.white.withOpacity(0.5),
                      height: 0,
                    ),
                  ],
                ),
              ),
            ),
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
      case 'New':
        radioButtonColor = Colors.green;
        break;
      default:
        radioButtonColor = AppColors.primary;
    }

    return Theme(
      data: ThemeData(
        unselectedWidgetColor: radioButtonColor,
        // Outline color matches the radio button color when not selected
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
            } else if (item == 'New') {
              return Colors.green; // Pink color for unselected "New" option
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
            Constants.inspection.dependencies?[dependencyCurrentIndex]
                .areas?[areaCurrentIndex].condition = item;
            Constants.myLocalDB.put(
                Constants.currentInspectionId, Constants.inspection.toJson());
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
                    Constants.inspection.dependencies?[dependencyCurrentIndex]
                        .areas?[areaCurrentIndex].condition = value;
                    Constants.myLocalDB.put(Constants.currentInspectionId,
                        Constants.inspection.toJson());
                  });
                },
                activeColor: radioButtonColor, // Active color when selected
              ),
              Text(
                item,
                style: const TextStyle(
                  color: Bw.lightBlue,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Spacer(),
              // const Padding(
              //   padding: EdgeInsets.only(right: 20),
              //   child: Icon(
              //     Icons.arrow_forward_ios,
              //     size: 12,
              //     color: AppColors.white,
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
