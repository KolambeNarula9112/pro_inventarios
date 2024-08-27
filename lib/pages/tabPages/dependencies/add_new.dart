import 'dart:convert';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/features/area_master/presentation/controllers/area_master_controller.dart';
import 'package:fabioo/model/dependenciesModel/dependencies_types_model.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/addnew_appbar.dart';
import 'package:flutter/material.dart';
import 'package:fabioo/component/popupmenu/add_new_popup.dart';
import 'package:get/get.dart';

import '../../../clean_architecture/features/dependency_master/presentation/controllers/dependency_master_controller.dart';

class AddNew extends StatefulWidget {
  final Function callback;
  final int currentIndex;
  final String title;

  const AddNew(
      {required this.title,
      required this.callback,
      this.currentIndex = -1,
      super.key});

  @override
  State<AddNew> createState() => _AddNewState();
}

class _AddNewState extends State<AddNew> {
  late List<DependenciesItems> items = [];

  //List<int> itemsMaster = [];
  // final DependencyMasterController dependencyMasterController = Get.find();
  // final AreaMasterController areaMasterController = Get.find();

  @override
  void initState() {
    super.initState();
    initializeItems();
  }

  initializeItems() {
    items = [];
    for (int i = 0; i < DependenciesTypes().items.length; i++) {
      if (DependenciesTypes().items[i].inspectionId ==
              Constants.currentInspectionId &&
          DependenciesTypes().items[i].primaryName?.toLowerCase() ==
              widget.title.toLowerCase()) {
        items.add(DependenciesTypes().items[i]);
      }
      // else if (DependenciesTypes().items[i].inspectionId ==
      //         Constants.currentInspectionId &&
      //     DependenciesTypes().items[i].primaryName?.toLowerCase() ==
      //         'area_master' &&
      //     widget.currentIndex != -1) {
      //   items.add(DependenciesTypes().items[i]);
      // }
    }
    // if (widget.title.toLowerCase() == 'dependencies') {
    //   dependencyMasterController.depMaster
    //       .map((e) => itemsMaster.add(0))
    //       .toList();
    // } else {
    //   areaMasterController.areaMaster.map((e) => itemsMaster.add(0)).toList();
    // }

    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget pos(int i, {String type = 'custom'}) {
    return Positioned(
      top: 0,
      left: 0,
      child: Container(
          height: 25,
          width: 30,
          decoration: const BoxDecoration(
            color: Color.fromRGBO(35, 35, 35, 0.15),
            border: Border(
                top: BorderSide(color: Colors.grey),
                left: BorderSide(color: Colors.grey)),
          ),
          child: Center(
            child: Text(items[i].count!.toString()),
          )
          // child: type == 'custom' // possible values custom or master
          //     ? Text(items[i].count!.toString())
          //     : Text(itemsMaster[i].toString())),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AddnewAppBar(
        title: widget.title,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 1 * screenWidth
                    : 1 * screenWidth,
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.001 * screenHeight
                    : 0.05 * screenHeight,
                color: AppColors.line,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 35, top: 15),
                child: Wrap(
                  alignment: WrapAlignment.start,
                  spacing: 10,
                  runSpacing: 15,
                  children: [
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return MyPopupContent(
                              title: widget.title,
                              initializeItemsCallback: initializeItems,
                            );
                          },
                        );
                      },
                      child: Container(
                        width: 100,
                        height: 80,
                        color: Colors.black,
                        child: Center(
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: const BoxDecoration(
                              color: Colors.blue, // Change color as needed
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 25,
                            ),
                          ),
                        ),
                      ),
                    ),
                    for (int i = 0; i < items.length; i++)
                      Stack(
                        children: [
                          InkWell(
                            onTap: () {
                              setState(() {
                                items[i].count = items[i].count! + 1;
                                for (int j = 0;
                                    j < DependenciesTypes().items.length;
                                    j++) {
                                  if (items[i] ==
                                      DependenciesTypes().items[j]) {
                                    DependenciesTypes().items[j].count =
                                        items[i].count;
                                  }
                                }
                                Constants.myLocalDB.put('dependenciesType',
                                    jsonEncode(DependenciesTypes().items));
                                switch (widget.title.toLowerCase()) {
                                  case 'dependencies':
                                    Dependencies dependency = Dependencies();
                                    // dependency.name =
                                    //     '${items[i].cardName} ${items[i].count}';
                                    dependency.name = '${items[i].cardName}';
                                    dependency.type = '${items[i].cardName}';
                                    Constants.inspection.dependencies ??= [];
                                    Constants.inspection.dependencies
                                        ?.add(dependency);
                                    Constants.myLocalDB.put(
                                        Constants.currentInspectionId,
                                        Constants.inspection.toJson());
                                    // final commonDepIndex = Constants.commonDep
                                    //     .indexWhere((e) =>
                                    //         e.name == dependency.name!.trim());
                                    //
                                    // if (commonDepIndex == -1) {
                                    //   Constants.commonDep.add(Dependencies(
                                    //       name: dependency.name!.trim(),
                                    //       isCustom: true));
                                    // }
                                    // Constants.myLocalDB.put(
                                    //     Constants.commonDepKey,
                                    //     jsonEncode(Constants.commonDep
                                    //         .map((e) => e.toJson())
                                    //         .toList()));

                                    break;
                                  default:
                                    Areas area = Areas();
                                    // area.name =
                                    //     '${items[i].cardName} ${items[i].count}';
                                    area.name = '${items[i].cardName}';
                                    Constants
                                        .inspection
                                        .dependencies?[widget.currentIndex]
                                        .areas ??= [];
                                    (Constants
                                        .inspection
                                        .dependencies?[widget.currentIndex]
                                        .areas
                                        ?.add(area));
                                    Constants.myLocalDB.put(
                                        Constants.currentInspectionId,
                                        Constants.inspection.toJson());
                                  // final commonAreaIndex = Constants.commonArea
                                  //     .indexWhere(
                                  //         (e) => e.name == area.name!.trim());
                                  //
                                  // if (commonAreaIndex == -1) {
                                  //   Constants.commonArea.add(Areas(
                                  //       name: area.name!.trim(),
                                  //       isCustom: true));
                                  // }
                                  //
                                  // Constants.myLocalDB.put(
                                  //     Constants.commonAreaKey,
                                  //     jsonEncode(Constants.commonArea
                                  //         .map((e) => e.toJson())
                                  //         .toList()));
                                }
                                Constants.myLocalDB.put(
                                    Constants.currentInspectionId,
                                    Constants.inspection.toJson());
                                widget.callback();
                              });
                            },
                            child: Container(
                              width: 100,
                              height: 80,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Center(child: Text(items[i].cardName!,textAlign: TextAlign.center)),
                            ),
                          ),
                          if (items[i].count! > 0) pos(i),
                          // Positioned(
                          //   top: 0,
                          //   right: 0,
                          //   child: GestureDetector(
                          //     onTap: () {
                          //       DependenciesTypes().dependencyTypes.removeAt(i);
                          //       setState(() {});
                          //     },
                          //     child: Container(
                          //       height: 25,
                          //       width: 30,
                          //       decoration: BoxDecoration(
                          //         color: Colors.red.withOpacity(0.1),
                          //         border: const Border(
                          //             top: BorderSide(color: Colors.grey),
                          //             right: BorderSide(color: Colors.grey)
                          //         ),
                          //       ),
                          //       child: const Center(
                          //         child: Icon(
                          //           Icons.delete,
                          //           size: 18,
                          //           color: Colors.red,
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    // if (widget.title.toLowerCase() == 'dependencies')
                    //   ...(dependencyMasterController.depMaster.map((e) {
                    //     int i = dependencyMasterController.depMaster.indexOf(e);
                    //     return Stack(children: [
                    //       InkWell(
                    //           onTap: () {
                    //             setState(() {});
                    //           },
                    //           child: Container(
                    //             width: 100,
                    //             height: 80,
                    //             decoration: BoxDecoration(
                    //               border: Border.all(color: Colors.grey),
                    //             ),
                    //             child: Center(child: Text(e.name)),
                    //           )),
                    //       if (itemsMaster[i] > 0) pos(i, type: 'master'),
                    //     ]);
                    //   }).toList()),
                    // if (widget.title.toLowerCase() != 'dependencies')
                    //   ...(areaMasterController.areaMaster.map((e) {
                    //     int i = areaMasterController.areaMaster.indexOf(e);
                    //     return Stack(children: [
                    //       InkWell(
                    //           onTap: () {
                    //             setState(() {});
                    //           },
                    //           child: Container(
                    //             width: 100,
                    //             height: 80,
                    //             decoration: BoxDecoration(
                    //               border: Border.all(color: Colors.grey),
                    //             ),
                    //             child: Center(child: Text(e.name)),
                    //           )),
                    //       if (itemsMaster[i] > 0) pos(i, type: 'master'),
                    //     ]);
                    //   }).toList()),
                  ],
                ),
              ),
              const SizedBox(height: 15)
            ],
          ),
        ),
      ),
    );
  }
}
