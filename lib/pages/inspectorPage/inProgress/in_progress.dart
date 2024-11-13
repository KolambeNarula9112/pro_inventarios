import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:deepcopy/deepcopy.dart';
import 'package:fabioo/api_path.dart';
import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/bindings/string.dart';
import 'package:fabioo/clean_architecture/core/utils/case.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_remote_datasource.dart';
import 'package:fabioo/clean_architecture/core/utils/log.dart';
import 'package:fabioo/clean_architecture/core/utils/text.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/clean_architecture/features/media_upload/data/model/media_upload_model.dart';
import 'package:fabioo/clean_architecture/features/media_upload/utils/sync.dart';
import 'package:fabioo/clean_architecture/features/template/data/model/template_model.dart';
import 'package:fabioo/clean_architecture/features/template/presentation/views/select_template.dart';
import 'package:fabioo/component/popupmenu/popup_menu_template.dart';
import 'package:fabioo/component/popupmenu/popupmenu.dart';
import 'package:fabioo/model/dependenciesModel/dependencies_types_model.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/pages/edit/edit_screen.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:fabioo/services/storage_service.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/pages/inspectorPage/inspection_controller.dart';
import 'package:path_provider/path_provider.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:uuid/uuid.dart';
import 'package:workmanager/workmanager.dart';
import 'package:http/http.dart' as http;
import 'package:fabioo/clean_architecture/features/template/presentation/views/dependencies.dart'
    as dep;
import 'package:json_store/json_store.dart';

import '../../../clean_architecture/features/area_master/presentation/controllers/area_master_controller.dart';
import '../../../clean_architecture/features/dependency_master/presentation/controllers/dependency_master_controller.dart';
import '../../../routes.dart';

class InProgress extends StatefulWidget {
  const InProgress({super.key});

  @override
  State<InProgress> createState() => _InProgressState();
}

class _InProgressState extends State<InProgress> {
  final InspectorController inspectionController = Get.find();
  final AuthService authService = Get.find();
  final DependencyMasterController dependencyMasterController = Get.find();
  final AreaMasterController areaMasterController = Get.find();
  bool syncStatus = false;
  List<String> syncButtonPress = [];
  List<Timer?> loadTimers = [];

  @override
  void dispose() {
    loadTimers.map((e) => e?.cancel()).toList();
    super.dispose();
  }

  @override
  void initState() {
    DatabaseReference ref = FirebaseDatabase.instance.ref('sync_percentage');
    DatabaseReference refStatus = FirebaseDatabase.instance.ref('final_done');
    DatabaseReference refSyncStatus =
        FirebaseDatabase.instance.ref('sync_done');
    ref.onValue.listen((DatabaseEvent event) {
      final syncPercentageData = event.snapshot.value;
      // Debug("syncPercentageData", syncPercentageData.runtimeType);
      if (syncPercentageData != null) {
        (syncPercentageData as Map<Object?, Object?>).forEach((k, v) =>
            syncPercentage[k.toString()] = double.tryParse(v.toString()));
        setState(() {});
        Debug("syncPercentageBackend", syncPercentage);
      }
    });

    refSyncStatus.onValue.listen((DatabaseEvent event) {
      final syncPercentageStatus = event.snapshot.value;
      if (syncPercentageStatus != null) {
        Debug.info("sync_sync_called");
        (syncPercentageStatus as Map<Object?, Object?>).forEach((k, v) {
          setState(() {
            syncButtonPress.remove(k.toString());
            syncPercentage[k.toString()] = 0;
          });
        });
      }
    });
    refStatus.onValue.listen((DatabaseEvent event) {
      final syncPercentageStatus = event.snapshot.value;
      if (syncPercentageStatus != null) {
        Debug.info("final_final_called");
        (syncPercentageStatus as Map<Object?, Object?>).forEach((k, v) {
          inspectionController.inspectionStatusUpdate(
              context, k.toString(), {"status": "Finalized"});
          //Constants.myLocalDB.delete(Constants.currentInspectionId);
          setState(() {
            syncButtonPress.remove(k.toString());
            syncPercentage[k.toString()] = 0;
          });
          // if (Constants.myLocalDB.containsKey('dependenciesType')) {
          //   List<Map<dynamic, dynamic>> items = [];
          //   for (var item
          //   in jsonDecode((Constants.myLocalDB.get('dependenciesType')))) {
          //     // filter dep and area other than the current inspection that's getting finalized
          //     final depItem = DependenciesItems.fromJson(item);
          //     if (depItem.inspectionId != k.toString()) {
          //       items.add(item);
          //     }
          //   }
          //   Constants.myLocalDB.put('dependenciesType', jsonEncode(items));
          // }
        });
      }
    });
    super.initState();
  }

  Map<String, dynamic> syncPercentage = {};

  sequenceCheck(Inspection progressItem, {String type = 'edit'}) async {
    Constants.currentInspectionId = progressItem.sId ?? '';

    Constants.inspection = Inspection();
    await Case.prefs.reload();
    final inspectionUpTime = await Hand.get(
        '${Constants.currentInspectionId}_up_time'); // last sync upload time
    final inspectionDownTime = await Hand.get(
        '${Constants.currentInspectionId}_down_time'); // last sync download time

    if ((progressItem.type == 'check-out' && inspectionDownTime == null) ||
        (progressItem.type == 'conference' && inspectionDownTime == null) ||
        (progressItem.type == 'additional' && inspectionDownTime == null)) {
      Get.dialog(AlertDialog(
        title: Text(
          "Please sync before $type",
          style: const TextStyle(fontSize: 14),
        ),
      ));
      return;
    }
  }

  syncInspection(Inspection progressItem, {type = "sync"}) async {
    Constants.currentInspectionId = progressItem.sId ?? '';
    setState(() {
      syncButtonPress.add(Constants.currentInspectionId);
    });
    await Case.prefs.reload();
    final inspectionUpTime = Hand.get(
        '${Constants.currentInspectionId}_up_time'); // last sync upload time
    final inspectionDownTime = Hand.get(
        '${Constants.currentInspectionId}_down_time'); // last sync download time

    if (Constants.currentInspectionId.isNotEmpty) {
      /**************************/
      // Log.reset(Constants
      //     .currentInspectionId);
      // Sync.clearInspection(
      //     Constants
      //         .currentInspectionId,
      //     data: true);
      // Sync.createFolderInAppDocDir(
      //         Constants
      //             .currentInspectionId)
      //     .then((inspectionDirPath) {
      //   Debug("media_directory_path",
      //       inspectionDirPath);
      // });
      // Debug.info(
      //     "data cleared successfully");
      // return;
      /**************************/

      Debug("data_data", progressItem.toJson());

      Log.rs(Constants.currentInspectionId).then((syncStatus) {
        // if (syncStatus !=
        //         'sync_inprocess' &&
        //     syncStatus != 'error') {
        Sync.createFolderInAppDocDir(Constants.currentInspectionId)
            .then((inspectionDirPath) async {
          Debug("media_directory_path", inspectionDirPath);
          /* clear inspection data and media files from local */
          // Sync.clearInspection(
          //     Constants
          //         .currentInspectionId,
          //     data: true);

          // final dynamic inspectionData = (progressItem
          //                     .type ==
          //                 'check-out' &&
          //             inspectionDownTime ==
          //                 null) ||
          //         (progressItem.type ==
          //                 'conference' &&
          //             inspectionDownTime ==
          //                 null)
          //     ?  jsonStore.setItem(
          //         'inspectionData',
          //         progressItem
          //             .toJson())
          //     :  jsonEncode(Constants
          //         .myLocalDB
          //         .get(Constants
          //             .currentInspectionId));
          JsonStore jsonStore = JsonStore(dbName: 'pro_inventarios_inspection');
          dynamic inspectionData = "";
          if ((progressItem.type == 'check-out' &&
                  inspectionDownTime == null) ||
              (progressItem.type == 'conference' &&
                  inspectionDownTime == null) ||
              (progressItem.type == 'additional' &&
                  inspectionDownTime == null)) {
            await jsonStore
                .setItem('inspectionData', progressItem.toJson())
                .onError((error, stackTrace) {
              syncButtonPress.remove(progressItem.sId);
              Debug("storage_exception", [error, stackTrace]);
            });
          } else {
            // inspectionData =
            //     jsonEncode(Constants
            //         .myLocalDB
            //         .get(Constants
            //             .currentInspectionId));
            try {
              await jsonStore.setItem(
                  'inspectionData',
                  Inspection.fromJson(Constants.myLocalDB
                          .get(Constants.currentInspectionId))
                      .toJson());

              if (progressItem.status != null &&
                  progressItem.status == "Finalized") {
                //Constants.myLocalDB.delete(Constants.currentInspectionId);
              }
            } catch (error, stackTrace) {
              syncButtonPress.remove(progressItem.sId);
              Debug("storage_exception", [
                error,
                stackTrace,
              ]);
            }
          }

          Workmanager().registerOneOffTask(
              Constants.currentInspectionId,
              // task id
              Constants.currentInspectionId,
              // task name
              inputData: {
                'inspectionType': progressItem.type,
                'authToken': authService.authToken.value,
                'inspectionId': Constants.currentInspectionId,
                'inspectionData': inspectionData,
                'evenType': type
              }).then((value) {
            Timer t = Timer(const Duration(seconds: 5), () {
              // setState(() {
              //   syncButtonPress.remove(Constants.currentInspectionId);
              // });
            });
            loadTimers.add(t);
          }).onError((error, stackTrace) {
            Debug("work_manager_error", [error, stackTrace]);
            // setState(() {
            //   syncButtonPress.remove(Constants.currentInspectionId);
            // });
          });
        });
        // } else {
        //   Get.dialog(
        //       const AlertDialog(
        //     title: Text(
        //         "Sync in-progress"),
        //   ));
        // }
      });
    } else {
      Get.dialog(const AlertDialog(
        title: Text("Inspection id not found"),
      ));
    }
  }

  addMasterDepArea({String type = "template"}) {
    //List<String> depType = [];
    dependencyMasterController.depMaster.map((e) {
      DependenciesTypes().items.add(DependenciesItems.fromJson({
            "cardName": e.name,
            "primaryName": "dependencies",
            "inspectionId": type == 'template'
                ? Constants.currentTemplateId
                : Constants.currentInspectionId,
            "count": 0
          }));
      //depType.add(e.name);
    }).toList();
    //DependenciesTypes().items.sort((a, b) => a.cardName!.compareTo(b.cardName!));
    /*
    depType.map((dtCardName) {
      areaMasterController.areaMaster.map((e) {
        DependenciesTypes().items.add(DependenciesItems.fromJson({
          "cardName": e.name,
          "primaryName": dtCardName,
          "inspectionId": type == 'template'
              ? Constants.currentTemplateId
              : Constants.currentInspectionId,
          "count": 0
        }));
      }).toList();
    }).toList();
    */
  }

  buttonWithProgress(Inspection inspection, double screenWidth,
      {isEmptyButton = false}) {
    String inspectionId = inspection.sId!;
    return syncPercentage[inspectionId] != null &&
            syncPercentage[inspectionId] != 0
        ? Center(
            child: CircularPercentIndicator(
            radius: 12.0,
            lineWidth: 2.0,
            percent: syncPercentage[inspectionId] / 100,
            center: Text(syncPercentage[inspectionId].floor().toString(),
                style: const TextStyle(fontSize: 10)),
            progressColor: AppColors.primary,
          ))
        : syncButtonPress.contains(inspectionId)
            ? const Center(
                child: SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(color: AppColors.primary)))
            : isEmptyButton
                ? const SizedBox()
                : InkWell(
                    onTap: () async {
                      sequenceCheck(inspection, type: 'finalize');

                      await syncInspection(inspection, type: 'finalized');
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.1 * screenWidth
                          : 0.05 * screenWidth,
                      height: (MediaQuery.of(context).size.shortestSide < 600)
                          ? 0.03 * screenWidth
                          : 0.2 * screenWidth,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: AppColors.primary.withOpacity(0.1),
                      ),
                      child: Center(
                        child: Text(
                          "Finalize".trr,
                          style: TextConstants.headingTextStyle5.copyWith(
                            fontSize:
                                MediaQuery.of(context).size.shortestSide < 600
                                    ? 0.011 * screenWidth
                                    : 0.05 * screenWidth,
                          ),
                        ),
                      ),
                    ),
                  );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return GetBuilder<InspectorController>(builder: (controller) {
      if (controller.tabIndex == 2) {
        if (controller.getTemplates == null ||
            controller.getTemplates!.isEmpty) {
          return Center(
            child: Text('No Data Available'.trr),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            controller.fetchTemplate();
          },
          child: ListView.builder(
              shrinkWrap: true,
              itemCount: controller.templateFilteredItems.length,
              itemBuilder: (context, index) {
                TemplateModel template =
                    controller.templateFilteredItems[index];

                return Padding(
                  padding: EdgeInsets.only(
                    // left: 0.088 * screenWidth,
                    // right: 0.078 * screenWidth,
                    top: 0.01 * screenWidth,

                    bottom: 0.01 * screenWidth,
                  ),
                  child: Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.83 * screenWidth
                        : 0.05 * screenWidth,
                    height: (MediaQuery.of(context).size.shortestSide < 600)
                        ? 0.09 * screenWidth
                        : 0.2 * screenWidth,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: AppColors.searchfield,
                      ),
                      color: AppColors.container,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: 0.01 * screenWidth,
                                    top: 0.01 * screenWidth,
                                  ),
                                  child: Text(
                                    // "${progressItem?.propertyId?.sId}",
                                    template.name!,
                                    style: TextConstants.headingTextStyle4
                                        .copyWith(
                                      fontSize: MediaQuery.of(context)
                                                  .size
                                                  .shortestSide <
                                              600
                                          ? 0.014 * screenWidth
                                          : 0.05 * screenWidth,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                left: 0.419 * screenWidth,
                                right: 0.01 * screenWidth,
                                top: 0.005 * screenWidth,
                              ),
                              child: SizedBox(
                                height: 30,
                                child: PopupMenuButton<String>(
                                  iconSize: 20,
                                  onSelected: (value) {
                                    Get.back();
                                    //       // Debug("temp",
                                    //       //     Constants.myLocalDB.get(template.id!));
                                    //       // Constants.myLocalDB.delete(template.id!);
                                    //       //return;
                                    //       Debug("tempi", [
                                    //         Constants.myLocalDB
                                    //             .get(Constants.currentTemplateId)
                                    //       ]);
                                    if (value == "Edit") {
                                      Debug.info("Edit");
                                      Constants.currentTemplateId =
                                          template.id!;
                                      if (Constants.myLocalDB.keys
                                          .contains(template.id!)) {
                                        dynamic temp = Constants.myLocalDB
                                            .get(template.id!);

                                        temp['id'] = template.id!;
                                        temp['name'] = template.name!;
                                        temp['addedAt'] = template.addedAt!;
                                        Constants.template =
                                            TemplateModel.fromMap(temp);
                                        Debug("saved_template",
                                            [temp, template.dependencies]);
                                      }
                                      DependenciesTypes().items = [];
                                      // Constants.myLocalDB
                                      //     .delete('dependenciesTypeTemplate');

                                      if (Constants.myLocalDB.containsKey(
                                          'dependenciesTypeTemplate')) {
                                        int currentInspectionDepItemCount = 0;
                                        for (var item in jsonDecode(
                                            (Constants.myLocalDB.get(
                                                'dependenciesTypeTemplate')))) {
                                          final depItem =
                                              DependenciesItems.fromJson(item);
                                          if (depItem.inspectionId ==
                                              Constants.currentTemplateId) {
                                            currentInspectionDepItemCount++;
                                          }
                                          DependenciesTypes()
                                              .items
                                              .add(depItem);
                                        }
                                        if (currentInspectionDepItemCount ==
                                            0) {
                                          addMasterDepArea();
                                        }
                                      } else {
                                        addMasterDepArea();
                                      }
                                      Debug(
                                          "test_temp_2",
                                          Constants.myLocalDB.get(
                                              '7be91e60-da30-1ff8-9938-5dc43656e022'));
                                      Debug("identifieridentifier", [
                                        Constants.currentTemplateId,
                                        template.id!,
                                        Constants.template,
                                        Constants.template.dependencies,
                                        Constants.myLocalDB
                                            .get('dependenciesTypeTemplate')
                                      ]);
                                      Get.to(() =>
                                          dep.Dependencies(template: template));
                                    } else if (value == "Delete") {
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            Widget cancelButton = TextButton(
                                              child: const Text("Cancel",
                                                  style: TextStyle(
                                                      color: Bw.deepBlue)),
                                              onPressed: () => Get.back(),
                                            );
                                            Widget continueButton = TextButton(
                                              child: const Text("Continue",
                                                  style: TextStyle(
                                                      color: Bw.deepBlue)),
                                              onPressed: () {
                                                controller.deleteTemplate(
                                                    template.id!);
                                                Get.back();
                                              },
                                            );
                                            // set up the AlertDialog
                                            AlertDialog alert = AlertDialog(
                                              title: const Text("Delete"),
                                              content: Text(
                                                  "Are you sure you want to delete this template?"
                                                      .trr),
                                              actions: [
                                                cancelButton,
                                                continueButton,
                                              ],
                                            );

                                            return alert;
                                          });
                                    }
                                  },
                                  itemBuilder: (BuildContext context) {
                                    // Define the menu items for the PopupMenuButton
                                    return <PopupMenuEntry<String>>[
                                      const PopupMenuItem<String>(
                                        value: "Edit",
                                        child: Text("Edit"),
                                      ),
                                      const PopupMenuItem<String>(
                                        value: "Delete",
                                        child: Text("Delete"),
                                      ),
                                    ];
                                  },
                                ),
                              ),

                              //
                              //     GestureDetector(
                              //   onTap: () {
                              //     showPopupMenuTemplate(context, (String type) {
                              //       Get.back();
                              //       // Debug("temp",
                              //       //     Constants.myLocalDB.get(template.id!));
                              //       // Constants.myLocalDB.delete(template.id!);
                              //       //return;
                              //       Debug("tempi", [
                              //         Constants.myLocalDB
                              //             .get(Constants.currentTemplateId)
                              //       ]);
                              //       switch (type) {
                              //         case 'Delete':
                              //           showDialog(
                              //               context: context,
                              //               builder: (context) {
                              //                 Widget cancelButton = TextButton(
                              //                   child: const Text("Cancel",
                              //                       style: TextStyle(
                              //                           color: Colors.amber)),
                              //                   onPressed: () {},
                              //                 );
                              //                 Widget continueButton = TextButton(
                              //                   child: const Text("Continue",
                              //                       style: TextStyle(
                              //                           color: Colors.amber)),
                              //                   onPressed: () {
                              //                     controller.deleteTemplate(
                              //                         template.id!);
                              //                     Get.back();
                              //                   },
                              //                 );
                              //                 // set up the AlertDialog
                              //                 AlertDialog alert = AlertDialog(
                              //                   title: const Text("Delete"),
                              //                   content: const Text(
                              //                       "Are you sure you want to delete this template?"),
                              //                   actions: [
                              //                     cancelButton,
                              //                     continueButton,
                              //                   ],
                              //                 );
                              //
                              //                 return alert;
                              //               });
                              //
                              //           break;
                              //         case 'Edit':
                              //           Debug.info("Edit");
                              //           Constants.currentTemplateId =
                              //               template.id!;
                              //           if (Constants.myLocalDB.keys
                              //               .contains(template.id!)) {
                              //             dynamic temp = Constants.myLocalDB
                              //                 .get(template.id!);
                              //
                              //             temp['id'] = template.id!;
                              //             temp['name'] = template.name!;
                              //             temp['addedAt'] = template.addedAt!;
                              //             Constants.template =
                              //                 TemplateModel.fromMap(temp);
                              //             Debug("saved_template",
                              //                 [temp, template.dependencies]);
                              //           }
                              //           DependenciesTypes().items = [];
                              //           if (Constants.myLocalDB.containsKey(
                              //               'dependenciesTypeTemplate')) {
                              //             for (var item in jsonDecode(
                              //                 (Constants.myLocalDB.get(
                              //                     'dependenciesTypeTemplate')))) {
                              //               DependenciesTypes().items.add(
                              //                   DependenciesItems.fromJson(item));
                              //             }
                              //           }
                              //           Debug(
                              //               "test_temp_2",
                              //               Constants.myLocalDB.get(
                              //                   '7be91e60-da30-1ff8-9938-5dc43656e022'));
                              //           Debug("identifieridentifier", [
                              //             Constants.currentTemplateId,
                              //             template.id!,
                              //             Constants.template,
                              //             Constants.template.dependencies,
                              //             Constants.myLocalDB
                              //                 .get('dependenciesTypeTemplate')
                              //           ]);
                              //           Get.to(() =>
                              //               dep.Dependencies(template: template));
                              //         default:
                              //       }
                              //     });
                              //   },
                              //   child: const Icon(
                              //     Icons.more_vert,
                              //     size: 20,
                              //   ),
                              // ),
                              //
                              //

                              //   ),
                              // ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                left: 0.025 * screenWidth,
                                top: 0.01 * screenWidth,
                              ),
                              child: Image.asset(
                                'assets/calendartick.png',
                                width: 17,
                                height: 17,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                left: 0.01 * screenWidth,
                                top: 0.01 * screenWidth,
                              ),
                              child: Text(
                                DateFormat('dd, MMM, yyyy')
                                    .format(template.addedAt!),
                                style:
                                    TextConstants.subheadingTextStyle1.copyWith(
                                  fontSize:
                                      MediaQuery.of(context).size.shortestSide <
                                              600
                                          ? 0.014 * screenWidth
                                          : 0.05 * screenWidth,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
        );
      }

      if (controller.inspectionModelLoading) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      } else if (controller.getInspections() == null ||
          controller.getInspections()!.isEmpty) {
        return Center(
          child: Text('No data available'.trr),
        );
      }

      return RefreshIndicator(
        onRefresh: () async {
          controller.fetchInspections().then((response) {
            controller.inspections = controller.getInspections()!;
            controller.filteredItems = controller.getInspections()!;
          });
        },
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: controller.filteredItems.length,
          itemBuilder: (context, index) {
            final progressItem = controller.filteredItems[index];
            Sync.createFolderInAppDocDir(progressItem.sId!);
            return Padding(
              padding: EdgeInsets.only(
                // left: 0.088 * screenWidth,
                // right: 0.088 * screenWidth,
                top: 0.01 * screenWidth,
                bottom: 0.01 * screenWidth,
              ),
              child: Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.83 * screenWidth
                    : 0.05 * screenWidth,
                height: (MediaQuery.of(context).size.shortestSide < 600)
                    ? 0.13 * screenWidth
                    : 0.2 * screenWidth,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: AppColors.searchfield,
                  ),
                  color: AppColors.container,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            if (progressItem.type == 'check-in')
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 0.025 * screenWidth,
                                  top: 0.01 * screenWidth,
                                ),
                                child: Image.asset(
                                  'assets/check_in.png',
                                  height: 25,
                                  // color: Colors.red,
                                ),
                              ),
                            if (progressItem.type == 'check-out')
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 0.025 * screenWidth,
                                  top: 0.01 * screenWidth,
                                ),
                                child: Image.asset(
                                  'assets/check_out.png',
                                  height: 25,
                                  // color: Colors.red,
                                ),
                              ),
                            if (progressItem.type == 'conference')
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 0.025 * screenWidth,
                                  top: 0.01 * screenWidth,
                                ),
                                child: Image.asset(
                                  'assets/conference.png',
                                  height: 25,
                                  // color: Colors.red,
                                ),
                              ),
                            if (progressItem.type == 'additional')
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 0.025 * screenWidth,
                                  top: 0.01 * screenWidth,
                                ),
                                child: Image.asset(
                                  'assets/additional.png',
                                  height: 25,
                                  // color: Colors.red,
                                ),
                              ),
                            Padding(
                              padding: EdgeInsets.only(
                                left: 0.01 * screenWidth,
                                top: 0.01 * screenWidth,
                              ),
                              child: progressItem.propertyId == null ||
                                      progressItem.propertyId?.uniqueId ==
                                          "null"
                                  ? Text("${progressItem.uniqueId}",
                                      style: TextConstants.headingTextStyle4
                                          .copyWith(
                                        fontSize: MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600
                                            ? 0.014 * screenWidth
                                            : 0.05 * screenWidth,
                                      ))
                                  : Text(
                                      // "${progressItem?.propertyId?.sId}",
                                      "${progressItem.uniqueId} ${progressItem.propertyId?.uniqueId.truncate(max: 30, suffix: "...")}",
                                      style: TextConstants.headingTextStyle4
                                          .copyWith(
                                        fontSize: MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600
                                            ? 0.014 * screenWidth
                                            : 0.05 * screenWidth,
                                      ),
                                    ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            left: 0.419 * screenWidth,
                            right: 0.01 * screenWidth,
                            top: 0.005 * screenWidth,
                          ),
                          child: GestureDetector(
                            onTap: () {
                              showPopupMenu(context, (String type) async {
                                Debug('assign_template', type);

                                Get.back();
                                switch (type) {
                                  case 'Delete':
                                    showDialog(
                                        context: context,
                                        builder: (context) {
                                          Widget cancelButton = TextButton(
                                            child: const Text("Cancel",
                                                style: TextStyle(
                                                    color: Bw.deepBlue)),
                                            onPressed: () => Get.back(),
                                          );
                                          Widget continueButton = TextButton(
                                            child: const Text("Continue",
                                                style: TextStyle(
                                                    color: Bw.deepBlue)),
                                            onPressed: () {
                                              inspectionController
                                                  .deleteInspection(context,
                                                      progressItem.sId);
                                              Get.back();
                                            },
                                          );
                                          // set up the AlertDialog
                                          AlertDialog alert = AlertDialog(
                                            title: const Text("Delete"),
                                            content: Text(
                                                "Are you sure you want to delete this inspection?"
                                                    .trr),
                                            actions: [
                                              cancelButton,
                                              continueButton,
                                            ],
                                          );

                                          return alert;
                                        });

                                    break;
                                  case 'Delete Local':
                                    Constants.myLocalDB
                                        .delete('dependenciesType');
                                    Constants.myLocalDB
                                        .delete(progressItem.sId);

                                    Get.offNamed(RoutesClass.inspectorpage,
                                        preventDuplicates: false);
                                    break;
                                  case 'Sync':
                                    await syncInspection(progressItem);
                                    break;
                                  case 'Sync Log':
                                    Constants.currentInspectionId =
                                        progressItem.sId ?? '';
                                    if (Constants
                                        .currentInspectionId.isNotEmpty) {
                                      Log.rl(Constants.currentInspectionId)
                                          .then((log) {
                                        String syncLog = log ?? '';

                                        if (syncLog.isNotEmpty) {
                                          Get.dialog(AlertDialog(
                                            title: Text(
                                              syncLog,
                                              style:
                                                  const TextStyle(fontSize: 14),
                                            ),
                                          ));
                                        } else {
                                          Get.dialog(const AlertDialog(
                                            title: Text("No Sync Running"),
                                          ));
                                        }
                                      });
                                    }
                                    break;
                                  case 'Assign Template':
                                    Debug.info("assign_template");
                                    showDialog(
                                        context: context,
                                        builder: (context) {
                                          List<TemplateModel>? templateList =
                                              controller.getTemplates;
                                          Debug("template_list", templateList);
                                          if (controller.getTemplates == null ||
                                              controller
                                                  .getTemplates!.isEmpty) {
                                            return const AlertDialog(
                                                content: SizedBox(
                                                    width: 100,
                                                    height: 50,
                                                    child: Center(
                                                        child: Text(
                                                            "No Template Available"))));
                                          } else {
                                            Constants.currentInspectionId =
                                                progressItem.sId ?? '';
                                            Constants.inspection = Inspection();
                                            if (Constants.myLocalDB.keys
                                                .contains(progressItem.sId)) {
                                              Constants.inspection =
                                                  Inspection.fromJson(Constants
                                                      .myLocalDB
                                                      .get(progressItem.sId));
                                            }
                                            return SelectTemplate(
                                                templateList: templateList!);
                                          }
                                        });
                                    // get all template
                                    // show in pop up with multi select CharacteristicsAdditionalDetails
                                    // get inspection with id
                                    // add dependencies of template to inspection
                                    // show success message
                                    break;
                                  default:
                                }
                              });
                            },
                            child: const Icon(
                              Icons.more_vert,
                              size: 20,
                            ),
                          ),

                          //   ),
                          // ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: 0.025 * screenWidth,
                            top: 0.01 * screenWidth,
                          ),
                          child: Image.asset(
                            'assets/calendartick.png',
                            width: 17,
                            height: 17,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            left: 0.01 * screenWidth,
                            top: 0.01 * screenWidth,
                          ),
                          child: Text(
                            (progressItem.surveyor!.surveyorDate != null)
                                ? DateFormat('dd-MMM-yyyy').format(DateTime.parse(
                                    '${progressItem.surveyor!.surveyorDate}'))
                                : '',
                            style: TextConstants.subheadingTextStyle1.copyWith(
                              fontSize:
                                  MediaQuery.of(context).size.shortestSide < 600
                                      ? 0.014 * screenWidth
                                      : 0.05 * screenWidth,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: 0.025 * screenWidth,
                              top: 0.001 * screenWidth,
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/location.png',
                                  width: 17,
                                  height: 17,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                          text:
                                              "${progressItem.propertyId?.complement ?? ''} ${progressItem.propertyId?.roadno ?? ''}  ${progressItem.propertyId?.street ?? ''} \n",
                                          style: TextConstants.headingTextStyle1
                                              .copyWith(
                                            fontSize: MediaQuery.of(context)
                                                        .size
                                                        .shortestSide <
                                                    600
                                                ? 0.014 * screenWidth
                                                : 0.05 * screenWidth,
                                          )),
                                      TextSpan(
                                          text:
                                              "${progressItem.propertyId?.city ?? ''} ${progressItem.propertyId?.state ?? ''} ${progressItem.propertyId?.pincode ?? ''} ",
                                          style: TextConstants.headingTextStyle1
                                              .copyWith(
                                            fontSize: MediaQuery.of(context)
                                                        .size
                                                        .shortestSide <
                                                    600
                                                ? 0.014 * screenWidth
                                                : 0.05 * screenWidth,
                                          )),
                                      WidgetSpan(
                                        child: Container(width: 10),
                                      ),
                                      TextSpan(
                                          text: "View to Map",
                                          style: TextConstants
                                              .subheadingTextStyle3
                                              .copyWith(
                                            fontSize: MediaQuery.of(context)
                                                        .size
                                                        .shortestSide <
                                                    600
                                                ? 0.01 * screenWidth
                                                : 0.05 * screenWidth,
                                            color: AppColors.primary,
                                          )),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: 0.01 * screenWidth,
                              top: 0.01 * screenWidth,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                if (progressItem.status == 'Assigned')
                                  Row(
                                    children: [
                                      const SizedBox(width: 10),
                                      GestureDetector(
                                        onTap: () {
                                          controller.setCurrentInspection(
                                              progressItem.sId);

                                          Get.to(EditScreen());
                                          // Get.toNamed(
                                          //     RoutesClass.editscreen);
                                        },
                                        child: Container(
                                          width: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.1 * screenWidth
                                              : 0.05 * screenWidth,
                                          height: (MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600)
                                              ? 0.03 * screenWidth
                                              : 0.2 * screenWidth,
                                          // width: 91,
                                          // height: 24,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color: AppColors.primary
                                                .withOpacity(0.1),
                                          ),
                                          child: Center(
                                            child: Text(
                                              "View Summary",
                                              style: TextConstants
                                                  .subheadingTextStyle4
                                                  .copyWith(
                                                fontSize: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.012 * screenWidth
                                                    : 0.05 * screenWidth,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Container(
                                        width: MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600
                                            ? 0.08 * screenWidth
                                            : 0.05 * screenWidth,
                                        height: (MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600)
                                            ? 0.03 * screenWidth
                                            : 0.2 * screenWidth,
                                        // width: 70,
                                        // height: 24,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          color:
                                              AppColors.reject.withOpacity(0.1),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Center(
                                              child: Image.asset(
                                                'assets/reject.png',
                                              ),
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              "Reject",
                                              style: TextConstants
                                                  .subheadingTextStyle4
                                                  .copyWith(
                                                      fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .shortestSide <
                                                              600
                                                          ? 0.012 * screenWidth
                                                          : 0.05 * screenWidth,
                                                      color: AppColors.reject),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      InkWell(
                                        onTap: () {
                                          Debug("inspectionStatusUpdate",
                                              progressItem.sId);
                                          inspectionController
                                              .inspectionStatusUpdate(
                                                  context,
                                                  progressItem.sId,
                                                  {"status": "Accepted"});
                                        },
                                        child: Container(
                                          width: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.08 * screenWidth
                                              : 0.05 * screenWidth,
                                          height: (MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600)
                                              ? 0.03 * screenWidth
                                              : 0.2 * screenWidth,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color: AppColors.accept
                                                .withOpacity(0.1),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Center(
                                                child: Image.asset(
                                                  'assets/accept.png',
                                                ),
                                              ),
                                              const SizedBox(width: 5),
                                              Text(
                                                "Accept",
                                                style: TextConstants
                                                    .subheadingTextStyle4
                                                    .copyWith(
                                                  fontSize: MediaQuery.of(
                                                                  context)
                                                              .size
                                                              .shortestSide <
                                                          600
                                                      ? 0.012 * screenWidth
                                                      : 0.05 * screenWidth,
                                                  color: AppColors.accept,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                if (progressItem.status == 'Accepted' ||
                                    progressItem.status ==
                                        'Created') // Widgets for odd indices
                                  Row(
                                    children: [
                                      // InkWell(
                                      //   onTap: () {
                                      //     // print(Constants.currentInspectionId);
                                      //     // Log.rl(Constants.currentInspectionId)
                                      //     //     .then((value) => print(value));
                                      //     //return;
                                      //     Constants.currentInspectionId =
                                      //         progressItem.sId ?? '';
                                      //     if (Constants
                                      //         .currentInspectionId.isNotEmpty) {
                                      //       Log.rl(Constants.currentInspectionId)
                                      //           .then((log) {
                                      //         String syncLog = log ?? '';

                                      //         if (syncLog.isNotEmpty) {
                                      //           // Get.defaultDialog(
                                      //           //     title: syncStatus
                                      //           //         .replaceAll('_', ' ')
                                      //           //         .toTitleCase(),
                                      //           //     content: Text(syncLog));
                                      //           Get.dialog(AlertDialog(
                                      //             title: Text(
                                      //               syncLog,
                                      //               style: const TextStyle(
                                      //                   fontSize: 14),
                                      //             ),
                                      //           ));
                                      //         } else {
                                      //           Get.dialog(const AlertDialog(
                                      //             title: Text("No Sync Running"),
                                      //           ));
                                      //         }
                                      //       });
                                      //     }
                                      //   },
                                      //   child: Container(
                                      //     width: MediaQuery.of(context)
                                      //                 .size
                                      //                 .shortestSide <
                                      //             600
                                      //         ? 0.1 * screenWidth
                                      //         : 0.05 * screenWidth,
                                      //     height: (MediaQuery.of(context)
                                      //                 .size
                                      //                 .shortestSide <
                                      //             600)
                                      //         ? 0.03 * screenWidth
                                      //         : 0.2 * screenWidth,
                                      //     decoration: BoxDecoration(
                                      //       borderRadius:
                                      //           BorderRadius.circular(5),
                                      //       color: AppColors.primary
                                      //           .withOpacity(0.1),
                                      //     ),
                                      //     child: Center(
                                      //       child: Text(
                                      //         "Log",
                                      //         style: TextConstants
                                      //             .headingTextStyle5
                                      //             .copyWith(
                                      //           fontSize: MediaQuery.of(context)
                                      //                       .size
                                      //                       .shortestSide <
                                      //                   600
                                      //               ? 0.011 * screenWidth
                                      //               : 0.05 * screenWidth,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),

                                      const SizedBox(width: 10),
                                      // syncButtonPress.contains(progressItem.sId)

                                      // syncPercentage[progressItem.sId] !=
                                      //             null &&
                                      //         syncPercentage[
                                      //                 progressItem.sId] !=
                                      //             0
                                      //     ? Center(
                                      //         child: CircularPercentIndicator(
                                      //         radius: 12.0,
                                      //         lineWidth: 2.0,
                                      //         percent: syncPercentage[
                                      //                 progressItem.sId] /
                                      //             100,
                                      //         center: Text(
                                      //             syncPercentage[
                                      //                     progressItem.sId]
                                      //                 .floor()
                                      //                 .toString(),
                                      //             style: const TextStyle(
                                      //                 fontSize: 10)),
                                      //         progressColor: AppColors.primary,
                                      //       ))
                                      //     : syncButtonPress
                                      //             .contains(progressItem.sId)
                                      //         ? const Center(
                                      //             child: SizedBox(
                                      //                 height: 20,
                                      //                 width: 20,
                                      //                 child:
                                      //                     CircularProgressIndicator(
                                      //                         color: AppColors
                                      //                             .primary)))
                                      //         : InkWell(
                                      //             onTap: () async {
                                      //               // Debug("checkoutinspectiondata",
                                      //               //     progressItem.toJson());
                                      //               // return;
                                      //               await syncInspection(
                                      //                   progressItem);
                                      //             },
                                      //             child: Container(
                                      //               width: MediaQuery.of(
                                      //                               context)
                                      //                           .size
                                      //                           .shortestSide <
                                      //                       600
                                      //                   ? 0.07 * screenWidth
                                      //                   : 0.05 * screenWidth,
                                      //               height: (MediaQuery.of(
                                      //                               context)
                                      //                           .size
                                      //                           .shortestSide <
                                      //                       600)
                                      //                   ? 0.03 * screenWidth
                                      //                   : 0.2 * screenWidth,
                                      //               // width: 50,
                                      //               // height: 24,
                                      //               decoration: BoxDecoration(
                                      //                 borderRadius:
                                      //                     BorderRadius.circular(
                                      //                         5),
                                      //                 color: AppColors.edit
                                      //                     .withOpacity(0.2),
                                      //               ),
                                      //               child: Center(
                                      //                 child: Text(
                                      //                   'Sync'.trr,
                                      //                   style: TextConstants
                                      //                       .headingTextStyle5
                                      //                       .copyWith(
                                      //                     fontSize: MediaQuery.of(
                                      //                                     context)
                                      //                                 .size
                                      //                                 .shortestSide <
                                      //                             600
                                      //                         ? 0.011 *
                                      //                             screenWidth
                                      //                         : 0.05 *
                                      //                             screenWidth,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //             ),
                                      //           ),
                                      // const SizedBox(width: 10),
                                      buttonWithProgress(
                                          progressItem, screenWidth),
                                      // finalize button with progress
                                      /**************/
                                      // syncPercentage[progressItem.sId] !=
                                      //             null &&
                                      //         syncPercentage[
                                      //                 progressItem.sId] !=
                                      //             0
                                      //     ? Center(
                                      //         child: CircularPercentIndicator(
                                      //         radius: 12.0,
                                      //         lineWidth: 2.0,
                                      //         percent: syncPercentage[
                                      //                 progressItem.sId] /
                                      //             100,
                                      //         center: Text(
                                      //             syncPercentage[
                                      //                     progressItem.sId]
                                      //                 .floor()
                                      //                 .toString(),
                                      //             style: const TextStyle(
                                      //                 fontSize: 10)),
                                      //         progressColor: AppColors.primary,
                                      //       ))
                                      //     : syncButtonPress
                                      //             .contains(progressItem.sId)
                                      //         ? const Center(
                                      //             child: SizedBox(
                                      //                 height: 20,
                                      //                 width: 20,
                                      //                 child:
                                      //                     CircularProgressIndicator(
                                      //                         color: AppColors
                                      //                             .primary)))
                                      //         : InkWell(
                                      //             onTap: () async {
                                      //               sequenceCheck(progressItem,
                                      //                   type: 'finalize');
                                      //               // progressItem.status =
                                      //               //     "Finalized";
                                      //               // Debug("finalized_status",
                                      //               //     progressItem.status);
                                      //               await syncInspection(
                                      //                   progressItem,
                                      //                   type: 'finalized');
                                      //
                                      //               // inspectionController
                                      //               //     .inspectionStatusUpdate(
                                      //               //         context,
                                      //               //         progressItem.sId,
                                      //               //         {"status": "Finalized"});
                                      //             },
                                      //             child: Container(
                                      //               width: MediaQuery.of(
                                      //                               context)
                                      //                           .size
                                      //                           .shortestSide <
                                      //                       600
                                      //                   ? 0.1 * screenWidth
                                      //                   : 0.05 * screenWidth,
                                      //               height: (MediaQuery.of(
                                      //                               context)
                                      //                           .size
                                      //                           .shortestSide <
                                      //                       600)
                                      //                   ? 0.03 * screenWidth
                                      //                   : 0.2 * screenWidth,
                                      //               decoration: BoxDecoration(
                                      //                 borderRadius:
                                      //                     BorderRadius.circular(
                                      //                         5),
                                      //                 color: AppColors.primary
                                      //                     .withOpacity(0.1),
                                      //               ),
                                      //               child: Center(
                                      //                 child: Text(
                                      //                   "Finalize".trr,
                                      //                   style: TextConstants
                                      //                       .headingTextStyle5
                                      //                       .copyWith(
                                      //                     fontSize: MediaQuery.of(
                                      //                                     context)
                                      //                                 .size
                                      //                                 .shortestSide <
                                      //                             600
                                      //                         ? 0.011 *
                                      //                             screenWidth
                                      //                         : 0.05 *
                                      //                             screenWidth,
                                      //                   ),
                                      //                 ),
                                      //               ),
                                      //             ),
                                      //           ),
                                      const SizedBox(width: 10),

                                      GestureDetector(
                                        onTap: () async {
                                          Constants.currentInspectionId =
                                              progressItem.sId ?? '';

                                          Constants.inspection = Inspection();
                                          await Case.prefs.reload();
                                          final inspectionUpTime = await Hand.get(
                                              '${Constants.currentInspectionId}_up_time'); // last sync upload time
                                          final inspectionDownTime = await Hand.get(
                                              '${Constants.currentInspectionId}_down_time'); // last sync download time

                                          if ((progressItem.type ==
                                                      'check-out' &&
                                                  inspectionDownTime == null) ||
                                              (progressItem.type ==
                                                      'conference' &&
                                                  inspectionDownTime == null) ||
                                              (progressItem.type ==
                                                      'additional' &&
                                                  inspectionDownTime == null)) {
                                            Get.dialog(const AlertDialog(
                                              title: Text(
                                                "Please sync before edit",
                                                style: TextStyle(fontSize: 14),
                                              ),
                                            ));
                                            return;
                                          }

                                          if (progressItem.type ==
                                                  'check-out' ||
                                              progressItem.type ==
                                                  'conference' ||
                                              progressItem.type ==
                                                  'additional') {
                                            final inspectionInCase = Hand.get(
                                                Constants.currentInspectionId);
                                            final inspectionInHive = Constants
                                                .myLocalDB
                                                .get(Constants
                                                    .currentInspectionId);
                                            Debug("inspectionInCase", [
                                              Constants.currentInspectionId,
                                              inspectionInCase
                                            ]);
                                            if (inspectionInHive == null &&
                                                inspectionInCase != null) {
                                              Constants.myLocalDB.put(
                                                  Constants.currentInspectionId,
                                                  inspectionInCase);
                                            }
                                            // await Hand.del(
                                            //     Constants.currentInspectionId);
                                            // await Constants.myLocalDB.delete(
                                            //     Constants.currentInspectionId);
                                          } else if (progressItem.type ==
                                              'check-in') {
                                            // if any error then save inspection to Constants.myLocalDB here
                                            Constants.inspection = progressItem;
                                          }
                                          Debug("Constants_inspection", [
                                            Constants.myLocalDB.keys,
                                            Constants.inspection.toJson()
                                          ]);
                                          if (Constants.myLocalDB.keys
                                              .contains(progressItem.sId)) {
                                            Constants.inspection =
                                                Inspection.fromJson(Constants
                                                    .myLocalDB
                                                    .get(progressItem.sId));
                                          }
                                          DependenciesTypes().items = [];
                                          // Constants.myLocalDB
                                          //     .delete('dependenciesType');

                                          if (Constants.myLocalDB.containsKey(
                                              'dependenciesType')) {
                                            int currentInspectionDepItemCount =
                                                0;
                                            for (var item in jsonDecode(
                                                (Constants.myLocalDB.get(
                                                    'dependenciesType')))) {
                                              final depItem =
                                                  DependenciesItems.fromJson(
                                                      item);
                                              if (depItem.inspectionId ==
                                                  Constants
                                                      .currentInspectionId) {
                                                currentInspectionDepItemCount++;
                                              }
                                              DependenciesTypes()
                                                  .items
                                                  .add(depItem);
                                              // refresh dependency types static object from local store
                                            }

                                            if (currentInspectionDepItemCount ==
                                                0) {
                                              addMasterDepArea(
                                                  type: "nonTemplate");
                                            }
                                          } else {
                                            addMasterDepArea(
                                                type: "nonTemplate");
                                          }

                                          // dependencyMasterController.depMaster
                                          //     .map((e) {
                                          //   DependenciesTypes().items.add(
                                          //           DependenciesItems.fromJson({
                                          //         "cardName": e.name,
                                          //         "primaryName": "dependencies",
                                          //         "inspectionId": Constants
                                          //             .currentInspectionId,
                                          //         "count": 0
                                          //       }));
                                          // }).toList();

                                          debugPrint(
                                              'material 12 ! ${(Constants.currentInspectionId)}');
                                          debugPrint(
                                              'material 12 ! ${(Constants.myLocalDB.keys)}');
                                          debugPrint(
                                              'material 123 ${Constants.myLocalDB.get('dependenciesType')}');
                                          debugPrint(
                                              'material 12 ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                          print("**********************");
                                          // debugPrint(
                                          //     jsonEncode(
                                          //         Constants.inspection.toJson()),
                                          //     wrapWidth: 1000);
                                          Debug(
                                              "_debugPrint",
                                              Constants.myLocalDB.get(Constants
                                                  .currentInspectionId));
                                          debugPrint(
                                              jsonEncode(Constants.myLocalDB
                                                  .get(Constants
                                                      .currentInspectionId)),
                                              wrapWidth: 1000);
                                          print("**********************");
                                          // Constants.inspection.dependencyPhotos = [];
                                          // Constants.inspection.dependencies?[1].nonConformities?.removeAt(5);
                                          // Constants.myLocalDB.put(Constants.currentInspectionId, Constants.inspection.toJson());
                                          controller.setCurrentInspection(
                                              progressItem.sId);
                                          Debug.info("edit_screen");
                                          Get.to(EditScreen());
                                        },
                                        child: Container(
                                          width: MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600
                                              ? 0.07 * screenWidth
                                              : 0.05 * screenWidth,
                                          height: (MediaQuery.of(context)
                                                      .size
                                                      .shortestSide <
                                                  600)
                                              ? 0.03 * screenWidth
                                              : 0.2 * screenWidth,
                                          // width: 50,
                                          // height: 24,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color:
                                                AppColors.edit.withOpacity(0.2),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                "Edit".trr,
                                                style: TextConstants
                                                    .headingTextStyle5
                                                    .copyWith(
                                                  fontSize: MediaQuery.of(
                                                                  context)
                                                              .size
                                                              .shortestSide <
                                                          600
                                                      ? 0.01 * screenWidth
                                                      : 0.05 * screenWidth,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                if (progressItem.status == 'Finalized')
                                  Row(children: [
                                    buttonWithProgress(
                                        progressItem, screenWidth,
                                        isEmptyButton: true),
                                    const SizedBox(width: 10),
                                    GestureDetector(
                                      onTap: () async {
                                        Sync.createFolderInAppDocDir(
                                                Constants.currentInspectionId)
                                            .then((inspectionDirPath) {});
                                        Constants.currentInspectionId =
                                            progressItem.sId ?? '';
                                        Constants.inspection = Inspection();

                                        await Case.prefs.reload();
                                        final inspectionUpTime = await Hand.get(
                                            '${Constants.currentInspectionId}_up_time'); // last sync upload time
                                        final inspectionDownTime = await Hand.get(
                                            '${Constants.currentInspectionId}_down_time'); // last sync download time

                                        if ((progressItem.type == 'check-out' &&
                                                inspectionDownTime == null) ||
                                            (progressItem.type ==
                                                    'conference' &&
                                                inspectionDownTime == null) ||
                                            (progressItem.type ==
                                                    'additional' &&
                                                inspectionDownTime == null)) {
                                          Get.dialog(const AlertDialog(
                                            title: Text(
                                              "Please sync before edit",
                                              style: TextStyle(fontSize: 14),
                                            ),
                                          ));
                                          return;
                                        }

                                        if (Constants.myLocalDB.keys
                                            .contains(progressItem.sId)) {
                                          Constants.inspection =
                                              Inspection.fromJson(Constants
                                                  .myLocalDB
                                                  .get(progressItem.sId));
                                        }

                                        DependenciesTypes().items = [];

                                        if (Constants.myLocalDB
                                            .containsKey('dependenciesType')) {
                                          int currentInspectionDepItemCount = 0;
                                          for (var item in jsonDecode((Constants
                                              .myLocalDB
                                              .get('dependenciesType')))) {
                                            final depItem =
                                                DependenciesItems.fromJson(
                                                    item);
                                            if (depItem.inspectionId ==
                                                progressItem.sId) {
                                              currentInspectionDepItemCount++;
                                            }
                                            Debug(
                                                "currentInspectionDepItemCount",
                                                currentInspectionDepItemCount);
                                            DependenciesTypes()
                                                .items
                                                .add(depItem);
                                          }

                                          if (currentInspectionDepItemCount ==
                                              0) {
                                            addMasterDepArea(
                                                type: "nonTemplate");
                                          }
                                        } else {
                                          addMasterDepArea(type: "nonTemplate");
                                        }
                                        debugPrint(
                                            'material 12 ! ${(Constants.currentInspectionId)}');
                                        debugPrint(
                                            'material 12 ! ${(Constants.myLocalDB.keys)}');
                                        debugPrint(
                                            'material 123 ${Constants.myLocalDB.get('dependenciesType')}');
                                        debugPrint(
                                            'material 12 ${Constants.myLocalDB.get(Constants.currentInspectionId)}');

                                        // Constants.inspection.dependencyPhotos = [];
                                        // Constants.inspection.dependencies?[1].nonConformities?.removeAt(5);
                                        // Constants.myLocalDB.put(Constants.currentInspectionId, Constants.inspection.toJson());
                                        controller.setCurrentInspection(
                                            progressItem.sId);

                                        inspectionController
                                            .inspectionStatusUpdate(
                                                context,
                                                progressItem.sId,
                                                {"status": "Accepted"});
                                        Constants.inspection.status =
                                            'Accepted';
                                        Constants.myLocalDB.put(
                                            progressItem.sId,
                                            Constants.inspection.toJson());
                                        Debug('status_changed',
                                            Constants.inspection.toJson());
                                        Get.to(const EditScreen());
                                        //});
                                      },
                                      child: Container(
                                        width: MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600
                                            ? 0.07 * screenWidth
                                            : 0.05 * screenWidth,
                                        height: (MediaQuery.of(context)
                                                    .size
                                                    .shortestSide <
                                                600)
                                            ? 0.03 * screenWidth
                                            : 0.2 * screenWidth,
                                        // width: 50,
                                        // height: 24,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          color:
                                              AppColors.edit.withOpacity(0.2),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Edit".trr,
                                              style: TextConstants
                                                  .headingTextStyle5
                                                  .copyWith(
                                                fontSize: MediaQuery.of(context)
                                                            .size
                                                            .shortestSide <
                                                        600
                                                    ? 0.01 * screenWidth
                                                    : 0.05 * screenWidth,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                  ])
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
