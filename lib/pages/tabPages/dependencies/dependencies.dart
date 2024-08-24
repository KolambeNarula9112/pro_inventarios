import 'dart:convert';
import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/dialog.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/clean_architecture/features/dependency_master/presentation/components/AddDependencyDialog.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart' as dep_model;
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/pages/inspectorPage/inspection_controller.dart';
import 'package:fabioo/pages/tabPages/Dependencies/add_new.dart';
import 'package:fabioo/pages/tabpages/Dependencies/dependencies_details.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:flutter/material.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/widgets/appbar.dart';
import 'package:get/get.dart';
import '../../../clean_architecture/core/utils/debugger.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';
import '../../../clean_architecture/features/template/utility/edit_dialog.dart';
import '../../../model/dependenciesModel/dependencies_types_model.dart';
import '../../../widgets/common_drawer.dart';

class Dependencies extends StatefulWidget {
  final Inspection inspection;

  const Dependencies({super.key, required this.inspection});

  @override
  State<Dependencies> createState() => _DependenciesState();
}

class _DependenciesState extends State<Dependencies> {
  InspectorController inspectorController = InspectorController();

  @override
  void initState() {
    super.initState();
    inspectorController.dependencyDescriptionController.text =
        Constants.inspection.dependencyDescription ?? '';
    updateCheckboxList();
    initCommonDependencies();
  }

  void initCommonDependencies() {
    final commonDependencies = Constants.myLocalDB.get(Constants.commonDepKey);
    final List<dep_model.Dependencies> commonDep = [];
    if (commonDependencies != null) {
      final commonDepJson = jsonDecode(commonDependencies);
      (commonDepJson as List).map((e) {
        commonDep.add(dep_model.Dependencies.fromJson(e));
      }).toList();
    }
    Constants.commonDep = commonDep;
  }

  callbackFunction() {
    setState(() {});
  }

  updateCheckboxList() {
    deleteCheckboxStatus = [];
    (Constants.inspection.dependencies ?? [])
        .map((e) => deleteCheckboxStatus.add(false))
        .toList();
  }

  updateDependencyType(String depItemName) {
    List<DependenciesItems> depItems = DependenciesTypes().items;
Debug("updateDependencyType",updateDependencyType);
      // DependenciesTypes().items.map((depItem){
      //   final index = DependenciesTypes().items.indexOf(depItem);
      //   if(depItem.inspectionId == Constants.currentInspectionId && depItem.cardName == depItemName){
      //     Debug("depItems", depItems[index].cardName);
          // if((depItem.count ?? 1) > 1){
          //   depItems[index].count = (depItems[index].count ?? 1) - 1;
          // }else{
          //   Debug("depItems", depItems[index].cardName);
          //   depItems.removeAt(index);
          // }
    //     }
    //   }).toList();
    // DependenciesTypes().items = depItems;
    // Constants.myLocalDB.put('dependenciesType',
    //     jsonEncode(depItems));
  }

  List<bool> deleteCheckboxStatus = [];
  bool deleteMode = false;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: MyAppBar(
        title: "",
        inspection: widget.inspection,
      ),
      drawer: const CommonDrawer(),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.001 * MediaQuery.of(context).size.height
                  : 0.05 * MediaQuery.of(context).size.height,
              color: AppColors.line,
            ),
            Expanded(
              child:
                  // SingleChildScrollView(
                  //   child:
                  Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: 0.09 * screenWidth,
                        ),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.shortestSide < 600
                              ? 0.6 * screenWidth
                              : 0.05 * screenWidth,
                          height: MediaQuery.of(context).size.shortestSide < 600
                              ? 0.075 * screenHeight
                              : 0.05 * screenHeight,
                          // color: Colors.green,
                          child: Text(
                            "Description".trr,
                            style: TextConstants.headingTextStyle3.copyWith(
                                fontSize: 0.015 * screenWidth,
                                color: AppColors.text),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: 0.09 * screenWidth,
                        ),
                        child: Container(
                          width: MediaQuery.of(context).size.shortestSide < 600
                              ? 0.65 * screenWidth
                              : 0.05 * screenWidth,
                          height: MediaQuery.of(context).size.shortestSide < 600
                              ? 0.25 * screenHeight
                              : 0.05 * screenHeight,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(3),
                            border: Border.all(
                              color: AppColors.divider.withOpacity(0.5),
                            ),
                          ),
                          child: TextField(
                            maxLines: 4,
                            minLines: 4,
                            showCursor: true,
                            readOnly: true,
                            onTap: () {
                              fullScreenKeyboard(
                                  context,
                                  inspectorController
                                      .dependencyDescriptionController
                                      .text, (text) {
                                inspectorController
                                    .dependencyDescriptionController
                                    .text = text;
                                Constants.inspection.dependencyDescription =
                                    text;
                                debugPrint(
                                    'inspection: ${Constants.inspection.dependencyDescription}');
                                Constants.myLocalDB.put(
                                    Constants.currentInspectionId,
                                    (Constants.inspection.toJson()));
                              });
                            },
                            controller: inspectorController
                                .dependencyDescriptionController,
                            decoration: InputDecoration(
                                hintText: 'Write Description'.trr,
                                hintStyle:
                                    TextConstants.subheadingTextStyle1.copyWith(
                                  fontSize: 0.012 * screenWidth,
                                  color: AppColors.text.withOpacity(0.3),
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5)),
                          ),
                        ),
                      ),

                      SizedBox(
                        width: 0.69 * screenWidth,
                        child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(children: <Widget>[
                              SizedBox(width: 0.09 * screenWidth),
                              const CameraModule(tabName: 'Dependencies')
                            ])),
                      )
                      // Padding(
                      //   padding: EdgeInsets.only(
                      //     left: 0.09 * screenWidth,
                      //     top: 0.005 * screenHeight,
                      //   ),
                      //   child: SizedBox(
                      //     width:
                      //         MediaQuery.of(context).size.shortestSide < 600
                      //             ? 0.625 * screenWidth
                      //             : 0.05 * screenWidth,
                      //     child: CameraModule(tabName: 'Dependencies'),
                      //   ),
                      // ),
                    ],
                  ),
                  SizedBox(
                    width: 0.01 * screenWidth,
                  ),
                  Column(
                    children: [
                      Card(
                        child: Container(
                          color: Colors.transparent,
                          width: MediaQuery.of(context).size.shortestSide < 600
                              ? 0.235 * screenWidth
                              : 0.05 * screenWidth,
                          child:
                              // ListView(
                              //   physics: const NeverScrollableScrollPhysics(),
                              //   shrinkWrap: true,
                              //   children:
                              Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  //PopupMenuWidget.showPopupMenu(context);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 1),
                                  child: ListTile(
                                    tileColor: Bw.deepBlue,
                                    shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(7))),
                                    contentPadding:
                                        EdgeInsetsDirectional.symmetric(
                                      horizontal: 0.02 * screenWidth,
                                      vertical: -0.2 * screenHeight,
                                    ),
                                    visualDensity: const VisualDensity(
                                      horizontal: 0,
                                      vertical: -4,
                                    ),
                                    title: Text(
                                      'Dependencies',
                                      style: TextConstants.headingTextStyle3
                                          .copyWith(
                                        fontSize: 0.018 * screenWidth,
                                        color: AppColors.white,
                                      ),
                                    ),
                                    trailing: InkWell(
                                      onTap: () {
                                        if (deleteMode == true) {
                                          //deleteCheckboxStatus
                                          final deleteSelected =
                                              deleteCheckboxStatus
                                                  .where((e) => e == true);
                                          if (deleteSelected.isEmpty) {
                                            setState(() {
                                              deleteMode = !deleteMode;
                                            });
                                            return;
                                          }

                                          deleteDialog(context, () {
                                            // deleteCheckboxStatus.map((e) {
                                            //   int index = deleteCheckboxStatus
                                            //       .indexOf(e);
                                            //   Debug("dep_index", index);
                                            //   if (deleteCheckboxStatus[index]) {
                                            //     Constants
                                            //         .inspection.dependencies
                                            //         ?.removeAt(index);
                                            //     updateDependencyType(Constants
                                            //         .inspection.dependencies![index].name!);
                                            //   }
                                            // }).toList();
                                            //
                                            // updateCheckboxList();
                                            //
                                            //
                                            //
                                            // Constants.myLocalDB.put(
                                            //     Constants.currentInspectionId,
                                            //     Constants.inspection.toJson());
                                            // setState(() {
                                            //   deleteMode = !deleteMode;
                                            // });
                                          });
                                        } else {
                                          setState(() {
                                            deleteMode = !deleteMode;
                                          });
                                        }
                                      },
                                      child: deleteMode
                                          ? const Icon(
                                              Icons.delete,
                                              color: Bw.pureWhite,
                                              size: 15,
                                            )
                                          : const Icon(
                                              Icons.edit,
                                              color: Bw.pureWhite,
                                              size: 15,
                                            ),
                                    ),
                                    // trailing: Image.asset(
                                    //   color: Bw.deepBlue,
                                    //   "assets/navigation.png",
                                    //   height: 0.1 * screenHeight,
                                    //   width: 0.02 * screenWidth,
                                    // ),
                                  ),
                                ),
                              ),
                              // const Divider(
                              //   color: AppColors.white,
                              //   height: 0,
                              // ),

                              SizedBox(
                                height: screenHeight * 0.62,
                                child: ReorderableListView(
                                    physics: const ClampingScrollPhysics(),
                                    shrinkWrap: true,
                                    children: [
                                      for (int i = 0;
                                          i <
                                              (Constants.inspection
                                                          .dependencies ??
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
                                                    DependenciesDetails(
                                                        currentIndex: i));
                                              },
                                              child: Row(
                                                children: <Widget>[
                                                  deleteMode
                                                      ? Checkbox(
                                                          activeColor:
                                                              Bw.lightBlue,
                                                          value:
                                                              deleteCheckboxStatus[
                                                                  i],
                                                          onChanged: (bool?
                                                                  newValue) =>
                                                              setState(() {
                                                            deleteCheckboxStatus[
                                                                    i] =
                                                                newValue ??
                                                                    false;
                                                          }),
                                                        )
                                                      : const SizedBox(
                                                          width: 20,
                                                          height: 50,
                                                        ),
                                                  Expanded(
                                                      child: Text(
                                                    Constants
                                                            .inspection
                                                            .dependencies?[i]
                                                            .name ??
                                                        '',
                                                    style: TextConstants
                                                        .subheadingTextStyle1
                                                        .copyWith(
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            color: Bw.lightBlue,
                                                            fontSize: 0.015 *
                                                                screenWidth),
                                                  )),
                                                  deleteMode
                                                      ? InkWell(
                                                          onTap: () {
                                                            showDialog(
                                                                context:
                                                                    context,
                                                                builder: (context) =>
                                                                    EditDialog(
                                                                        type:
                                                                            'dependency',
                                                                        value: Constants.inspection.dependencies?[i].name ??
                                                                            '',
                                                                        onSave: (String
                                                                            updatedValue) {
                                                                          setState(
                                                                              () {
                                                                            Constants.inspection.dependencies![Constants.inspection.dependencies!.indexWhere((element) => element.name == Constants.inspection.dependencies?[i].name)].name =
                                                                                updatedValue;

                                                                            Constants.myLocalDB.put(Constants.currentInspectionId,
                                                                                Constants.inspection.toJson());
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
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  right: 20.0),
                                                          child: Icon(
                                                            Icons
                                                                .arrow_forward_ios,
                                                            size: 0.015 *
                                                                screenWidth,
                                                            color: Bw.lightBlue,
                                                          ),
                                                        ),
                                                ],
                                              ),
                                            ),

                                            //
                                            // ListTile(
                                            //   leading: ,
                                            //   visualDensity:
                                            //       const VisualDensity(
                                            //     horizontal: 0,
                                            //     vertical: -4,
                                            //   ),
                                            //   title: Text(
                                            //     Constants
                                            //             .inspection
                                            //             .dependencies?[i]
                                            //             .name ??
                                            //         '',
                                            //     style: TextConstants
                                            //         .subheadingTextStyle1
                                            //         .copyWith(
                                            //             fontWeight:
                                            //                 FontWeight.w700,
                                            //             color: Bw.lightBlue,
                                            //             fontSize: 0.015 *
                                            //                 screenWidth),
                                            //   ),
                                            //   trailing: Icon(
                                            //     Icons.arrow_forward_ios,
                                            //     size: 0.015 * screenWidth,
                                            //     color: AppColors.white,
                                            //   ),
                                            // ),
                                            //
                                            // GestureDetector(
                                            //   onPanEnd: (details) {
                                            //     deleteDialog(context, () {
                                            //       setState(() {
                                            //         Constants.inspection
                                            //             .dependencies!
                                            //             .removeAt(i);
                                            //         Constants.myLocalDB.put(
                                            //             Constants
                                            //                 .currentInspectionId,
                                            //             Constants.inspection
                                            //                 .toJson());
                                            //       });
                                            //     });
                                            //   },
                                            //   // onHorizontalDragUpdate: (details) {
                                            //   //   // Swiping in right direction.
                                            //   //   bool isSwiped = false;
                                            //   //   if (details.delta.dx > 0) {
                                            //   //     Debug.info("right swipe");
                                            //   //   }
                                            //   //
                                            //   //   // Swiping in left direction.
                                            //   //   if (details.delta.dx < 0) {
                                            //   //     if (!isSwiped) {
                                            //   //       Debug.info("left swipe");
                                            //   //       isSwiped = true;
                                            //   //     }
                                            //   //   }
                                            //   // },
                                            //   onLongPress: () {
                                            //     showDialog(
                                            //         context: context,
                                            //         builder: (context) =>
                                            //             EditDialog(
                                            //                 type: 'dependency',
                                            //                 value: Constants
                                            //                         .inspection
                                            //                         .dependencies?[
                                            //                             i]
                                            //                         .name ??
                                            //                     '',
                                            //                 onSave: (String
                                            //                     updatedValue) {
                                            //                   setState(() {
                                            //                     Constants
                                            //                         .inspection
                                            //                         .dependencies![Constants
                                            //                             .inspection
                                            //                             .dependencies!
                                            //                             .indexWhere((element) =>
                                            //                                 element.name ==
                                            //                                 Constants.inspection.dependencies?[i].name)]
                                            //                         .name = updatedValue;
                                            //
                                            //                     Constants.myLocalDB.put(
                                            //                         Constants
                                            //                             .currentInspectionId,
                                            //                         Constants
                                            //                             .inspection
                                            //                             .toJson());
                                            //                   });
                                            //
                                            //                   popScreen(
                                            //                       context);
                                            //                 }));
                                            //   },
                                            //   onTap: () {
                                            //     // debugPrint('!@#2 ${Constants.myLocalDB.get('dependencies')[i]}');
                                            //     nextScreen(
                                            //         context,
                                            //         DependenciesDetails(
                                            //             currentIndex: i));
                                            //   },
                                            //   child: ListTile(
                                            //     visualDensity:
                                            //         const VisualDensity(
                                            //       horizontal: 0,
                                            //       vertical: -4,
                                            //     ),
                                            //     title: Text(
                                            //       Constants
                                            //               .inspection
                                            //               .dependencies?[i]
                                            //               .name ??
                                            //           '',
                                            //       style: TextConstants
                                            //           .subheadingTextStyle1
                                            //           .copyWith(
                                            //               fontWeight:
                                            //                   FontWeight.w700,
                                            //               color: Bw.lightBlue,
                                            //               fontSize: 0.015 *
                                            //                   screenWidth),
                                            //     ),
                                            //     trailing: Icon(
                                            //       Icons.arrow_forward_ios,
                                            //       size: 0.015 * screenWidth,
                                            //       color: AppColors.white,
                                            //     ),
                                            //   ),
                                            // ),
                                            //
                                            if (i + 1 !=
                                                (Constants.inspection
                                                            .dependencies ??
                                                        [])
                                                    .length)
                                              Divider(
                                                color: Colors.grey[350],
                                                height: 0,
                                              )
                                          ],
                                        ),
                                    ],
                                    onReorder: (int oldIndex, int newIndex) {
                                      setState(() {
                                        if (oldIndex < newIndex) {
                                          newIndex -= 1;
                                        }
                                        final item = Constants
                                            .inspection.dependencies
                                            ?.removeAt(oldIndex);
                                        if (item != null) {
                                          Constants.inspection.dependencies
                                              ?.insert(newIndex, item);
                                        }
                                        updateCheckboxList();
                                        Constants.myLocalDB.put(
                                            Constants.currentInspectionId,
                                            Constants.inspection.toJson());
                                      });
                                    }),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                //),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        height: 40,
        width: 40,
        child: FloatingActionButton(
          onPressed: () {
            // showDialog(
            //     context: context,
            //     builder: (context) {
            //       return AddDependencyDialog(callback: () {
            //         updateCheckboxList();
            //         setState(() {});
            //         Get.back();
            //       });
            //     });
            nextScreen(
                context,
                AddNew(
                  title: 'Dependencies',
                  callback: callbackFunction,
                ));
          },
          backgroundColor: Bw.lightBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.0),
          ),
          child: const Icon(
            size: 35,
            Icons.add,
            color: Bw.pureWhite,
          ),
        ),
      ),
    );
  }
}
