import 'dart:convert';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/features/template/presentation/views/add_new_popup.dart';
import 'package:fabioo/model/dependenciesModel/dependencies_types_model.dart';
import 'package:fabioo/model/inspectionModel/dependencies.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/addnew_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../area_master/domain/entity/area_master.dart';
import '../../../area_master/presentation/controllers/area_master_controller.dart';
import '../../../dependency_master/presentation/controllers/dependency_master_controller.dart';

class AddNew extends StatefulWidget {
  final Function callback;
  final int currentIndex;
  final String title;
  final bool isTemplate;
  final String? parentId;

  const AddNew(
      {required this.title,
      required this.callback,
      this.currentIndex = -1,
      this.isTemplate = false,
      this.parentId,
      super.key});

  @override
  State<AddNew> createState() => _AddNewState();
}

class _AddNewState extends State<AddNew> {
  late List<DependenciesItems> items = [];

  final DependencyMasterController dependencyMasterController = Get.find();
  final AreaMasterController areaMasterController = Get.find();

  @override
  void initState() {
    super.initState();
    initializeItems();
  }

  initializeItems() {
    items = [];
    for (int i = 0; i < DependenciesTypes().items.length; i++) {
      // if (DependenciesTypes().items[i].inspectionId ==
      //         Constants.currentTemplateId &&
      //     DependenciesTypes().items[i].primaryName?.toLowerCase() ==
      //         widget.title.toLowerCase()) {
      //   items.add(DependenciesTypes().items[i]);
      // }
      // if dependency type is dependency
      if (DependenciesTypes().items[i].inspectionId ==
          Constants.currentTemplateId) {
        if (widget.title.toLowerCase() == 'dependencies' &&
            DependenciesTypes().items[i].primaryName?.toLowerCase() ==
                'dependencies') {
          items.add(DependenciesTypes().items[i]);
        }
        // else if (widget.parentId == null) {
        //   if (DependenciesTypes().items[i].primaryName?.toLowerCase() ==
        //       widget.title.toLowerCase()) {
        //         items.add(DependenciesTypes().items[i]);
        //   }
        // }
        // if dependency type is area
        else if (widget.title.isNotEmpty && DependenciesTypes().items[i].parentId == widget.parentId) {
          items.add(DependenciesTypes().items[i]);
        }
      }
    }
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AddnewAppBar(
        isTemplate: widget.isTemplate,
        title: widget.title,
        depIndex: widget.currentIndex,
        callback: widget.callback,
        refreshParentCallback: () => setState(() {}),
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
                              parentId: widget.parentId,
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
                                Constants.myLocalDB.put(
                                    'dependenciesTypeTemplate',
                                    jsonEncode(DependenciesTypes().items));
                                switch (widget.title.toLowerCase()) {
                                  case 'dependencies':
                                    addDependency('${items[i].cardName}',
                                        isTemplate: true,
                                        callback: (depId) => addMasterArea(
                                            '${items[i].cardName}',
                                            depId,
                                            areaMasterController.areaMaster));
                                    // Dependencies dependency = Dependencies();
                                    // // dependency.name =
                                    // //     '${items[i].cardName} ${items[i].count}';
                                    // dependency.name = '${items[i].cardName}';
                                    // Constants.template.dependencies ??= [];
                                    // Constants.template.dependencies
                                    //     ?.add(dependency);
                                    // Constants.myLocalDB.put(
                                    //     Constants.currentTemplateId,
                                    //     Constants.template.toJson());
                                    // add area for dependency

                                    break;
                                  default:
                                    addArea('${items[i].cardName}',
                                        widget.currentIndex,
                                        isTemplate: true);
                                  // Areas area = Areas();
                                  // // area.name =
                                  // //     '${items[i].cardName} ${items[i].count}';
                                  // area.name = '${items[i].cardName}';
                                  // Constants
                                  //     .template
                                  //     .dependencies?[widget.currentIndex]
                                  //     .areas ??= [];
                                  // (Constants
                                  //     .template
                                  //     .dependencies?[widget.currentIndex]
                                  //     .areas
                                  //     ?.add(area));
                                  // Constants.myLocalDB.put(
                                  //     Constants.currentTemplateId,
                                  //     Constants.template.toJson());
                                }
                                Constants.myLocalDB.put(
                                    Constants.currentTemplateId,
                                    Constants.template.toJson());
                                widget.callback.call();
                              });
                            },
                            child: Container(
                              width: 100,
                              height: 80,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Center(
                                  child: Text(items[i].cardName!,
                                      textAlign: TextAlign.center)),
                            ),
                          ),
                          if (items[i].count! > 0)
                            Positioned(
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
                                    child: Text(items[i].count!.toString())),
                              ),
                            ),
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
                      )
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
