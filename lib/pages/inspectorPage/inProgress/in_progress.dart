import 'dart:convert';
import 'dart:io';
import 'package:deepcopy/deepcopy.dart';
import 'package:fabioo/api_path.dart';
import 'package:fabioo/clean_architecture/core/utils/bindings/string.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_remote_datasource.dart';
import 'package:fabioo/clean_architecture/features/media_upload/data/model/media_upload_model.dart';
import 'package:fabioo/clean_architecture/features/media_upload/utils/sync.dart';
import 'package:fabioo/component/popupmenu/popupmenu.dart';
import 'package:fabioo/model/dependenciesModel/dependencies_types_model.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/pages/edit/edit_screen.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:fabioo/services/storage_service.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/pages/inspectorPage/inspection_controller.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import 'package:workmanager/workmanager.dart';
import 'package:http/http.dart' as http;

class InProgress extends StatefulWidget {
  const InProgress({super.key});

  @override
  State<InProgress> createState() => _InProgressState();
}

class _InProgressState extends State<InProgress> {
  final InspectorController inspectionController = Get.find();
  final AuthService authService = Get.find();

  bool syncStatus = false;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return GetBuilder<InspectorController>(builder: (controller) {
      if (controller.inspectionModelLoading) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      } else if (controller.getInspections() == null ||
          controller.getInspections()!.isEmpty) {
        return const Center(
          child: Text('No data available'),
        );
      }
      return ListView.builder(
        shrinkWrap: true,
        itemCount: controller.getInspections()!.length,
        itemBuilder: (context, index) {
          final progressItem = controller.getInspections()![index];
          return Padding(
            padding: EdgeInsets.only(
              left: 0.088 * screenWidth,
              top: 0.01 * screenWidth,
              right: 0.078 * screenWidth,
              bottom: 0.01 * screenWidth,
            ),
            child: Container(
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? 0.83 * screenWidth
                  : 0.05 * screenWidth,
              height: (MediaQuery.of(context).size.shortestSide < 600)
                  ? 0.12 * screenWidth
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
                            child: Text(
                              // "${progressItem?.propertyId?.sId}",
                              "${progressItem.uniqueId} ${progressItem.propertyId?.uniqueId}",
                              style: TextConstants.headingTextStyle4.copyWith(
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
                      Padding(
                        padding: EdgeInsets.only(
                          left: 0.419 * screenWidth,
                          right: 0.01 * screenWidth,
                          top: 0.005 * screenWidth,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            showPopupMenu(context);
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
                              : 'null',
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
                                            "${progressItem.propertyId?.complement} ${progressItem.propertyId?.roadno}  ${progressItem.propertyId?.street} \n",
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
                                            "${progressItem.propertyId?.city} ${progressItem.propertyId?.state} ${progressItem.propertyId?.pincode} ",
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
                                        borderRadius: BorderRadius.circular(5),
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
                                          color:
                                              AppColors.accept.withOpacity(0.1),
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
                                                fontSize: MediaQuery.of(context)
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
                              if (progressItem.status ==
                                  'Accepted') // Widgets for odd indices
                                Row(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        StorageService().initStorage().then(
                                            (value) => print(
                                                StorageService.get().gl(
                                                    Constants
                                                        .currentInspectionId)));
                                        // Get.putAsync(() => StorageService()
                                        //         .initStorage()
                                        //         .then((value) {
                                        // print(StorageService.get().gl(
                                        //     Constants
                                        //         .currentInspectionId));
                                        // }));
                                        //     .then((value) {
                                        //   print(StorageService.get().gl(
                                        //       Constants.currentInspectionId));
                                        // });

                                        return;
                                        Constants.currentInspectionId =
                                            progressItem.sId ?? '';
                                        if (Constants
                                            .currentInspectionId.isNotEmpty) {
                                          StorageService syncStatusObj =
                                              StorageService();
                                          syncStatusObj
                                              .initInspection(
                                                  Constants.currentInspectionId)
                                              .then((value) {
                                            print(
                                                Constants.currentInspectionId);
                                            print(value.syncStatus);
                                            print(value.syncCurrentStatus);
                                            print(StorageService.get().gl(
                                                Constants.currentInspectionId));
                                          });

                                          String syncStatus =
                                              syncStatusObj.syncStatus ?? '';
                                          if (syncStatus.isNotEmpty) {
                                            String syncLog =
                                                syncStatusObj.getLog ?? '';

                                            Get.defaultDialog(
                                                title: syncStatus
                                                    .replaceAll('_', ' ')
                                                    .toTitleCase(),
                                                content: Text(syncLog));
                                          } else {
                                            Get.dialog(const AlertDialog(
                                              title: Text("No Sync Running"),
                                            ));
                                          }
                                        }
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
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          color: AppColors.primary
                                              .withOpacity(0.1),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Log",
                                            style: TextConstants
                                                .headingTextStyle5
                                                .copyWith(
                                              fontSize: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.011 * screenWidth
                                                  : 0.05 * screenWidth,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    syncStatus
                                        ? const Center(
                                            child: SizedBox(
                                                height: 20,
                                                width: 20,
                                                child:
                                                    CircularProgressIndicator(
                                                        color:
                                                            AppColors.primary)))
                                        : InkWell(
                                            onTap: () {
                                              // StorageService obj1 =
                                              //     StorageService();
                                              // obj1.initInspection('insp1');
                                              // obj1.resetLog();
                                              // obj1.log("log1");

                                              // StorageService obj2 =
                                              //     StorageService();
                                              // obj2.initInspection('insp2');
                                              // obj2.resetLog();
                                              // obj2.log("log2");

                                              // Debug.info(obj1.getLog ?? '');
                                              // Debug.info(obj2.getLog ?? '');

                                              // const desPath =
                                              //     '/data/user/0/com.example.fabioo/app_flutter/664ae92a4c770376074bf427/test_file.jpg';
                                              // File sourceFile = File(
                                              //     '/data/user/0/com.example.fabioo/cache/CAP2355727958435646232.jpg');
                                              // sourceFile.rename(desPath);
                                              //print(destinationFile.path);

                                              // print(Constants.myLocalDB.get(
                                              //     Constants
                                              //         .currentInspectionId));
                                              // return;
                                              Constants.currentInspectionId =
                                                  progressItem.sId ?? '';

                                              if (Constants.currentInspectionId
                                                  .isNotEmpty) {
                                                StorageService ssInsp =
                                                    StorageService();
                                                ssInsp.initInspection(Constants
                                                    .currentInspectionId);
                                                /**************************/
                                                // ssInsp.reset();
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
                                                // return;
                                                /**************************/
                                                String syncStatus =
                                                    ssInsp.syncStatus ?? '';
                                                // if (syncStatus !=
                                                //     'sync_inprocess') {
                                                Sync.createFolderInAppDocDir(
                                                        Constants
                                                            .currentInspectionId)
                                                    .then((inspectionDirPath) {
                                                  Debug("media_directory_path",
                                                      inspectionDirPath);
                                                  /* clear inspection data and media files from local */
                                                  // Sync.clearInspection(
                                                  //     Constants
                                                  //         .currentInspectionId,
                                                  //     data: true);

                                                  Workmanager()
                                                      .registerOneOffTask(
                                                          "proInventariosSync4", // task id
                                                          "proInventariosSync4", // task name
                                                          inputData: {
                                                        'authToken': authService
                                                            .authToken.value,
                                                        'inspectionId': Constants
                                                            .currentInspectionId,
                                                        'inspectionData':
                                                            jsonEncode(Constants
                                                                .myLocalDB
                                                                .get(Constants
                                                                    .currentInspectionId))
                                                      }).onError((error,
                                                              stackTrace) =>
                                                          Debug(
                                                              "work_manager_error",
                                                              [
                                                                error,
                                                                stackTrace
                                                              ]));
                                                });
                                                // } else {
                                                //   Get.dialog(const AlertDialog(
                                                //     title: Text(
                                                //         "Sync in-progress"),
                                                //   ));
                                                // }
                                              } else {
                                                Get.dialog(const AlertDialog(
                                                  title: Text(
                                                      "Inspection id not found"),
                                                ));
                                              }

                                              // const cachePath =
                                              //     "/data/user/0/com.example.fabioo/cache/CAP2355727958435646232.jpg";
                                              // moveFileToUploadDirectory(
                                              //     cachePath, "test_file.jpg");
                                              // return;
                                              // print(
                                              //     StorageService.get().getLog);
                                              // return;

                                              // http.Client client =
                                              //     http.Client();
                                              // final dto =
                                              //     GenericRemoteDatasourceImplementation(
                                              //         client: client);
                                              // const endpointUploadFile =
                                              //     '${Constants.proInventariosBaseAPI}${APIPath.uploadInspectionMedia}';
                                              // dto.createRequestMultipart<
                                              //     MediaUploadModel>({
                                              //   'file':
                                              //       "/data/user/0/com.example.fabioo/cache/CAP4464606031746846142.jpg"
                                              // }, endpointUploadFile).then(
                                              //     (value) {
                                              //   Debug("file_upload_response",
                                              //       value);
                                              //   // Map<String, dynamic> data = {
                                              //   //   inputData['inspectionFieldKey']: inputData['inspectionFieldValue']
                                              //   // };
                                              // }).onError((error, stackTrace) {
                                              //   Debug("upload_error",
                                              //       [error, stackTrace]);
                                              // });

                                              // datakeys = [];
                                              // dataCopy = nestedJson.deepcopy();
                                              // recursiveTraverse(dataCopy);
                                              // Debug("after_key_replace",
                                              //     jsonEncode(dataCopy));
                                              // recursiveTraverse(dataCopy,
                                              //     type: "replaceUrl");
                                              // Debug("back_back",
                                              //     jsonEncode(dataCopy));
                                              // recursiveTraverse(dataCopy);
                                              // Debug.info(jsonEncode(dataCopy));
                                              // recursiveTraverse(dataCopy);
                                              // Debug.info(jsonEncode(dataCopy));

                                              //Debug("data_keys", datakeys);

                                              final List<Map<String, String>>
                                                  test = [
                                                {
                                                  'bcbe03b0-5afe-1fe6-8981-9932c2573503':
                                                      '/data/user/0/com.example.fabioo/cache/CAP2259082323676972051.jpg'
                                                },
                                                {
                                                  'be286920-5afe-1fe6-8981-9932c2573503':
                                                      '/data/user/0/com.example.fabioo/cache/CAP5809068874201212762.jpg'
                                                },
                                                {
                                                  'bf100a00-5afe-1fe6-8981-9932c2573503':
                                                      '/data/user/0/com.example.fabioo/cache/CAP2259082323676972053.jpg'
                                                },
                                                {
                                                  'bf7cd590-5afe-1fe6-8981-9932c2573503':
                                                      '/data/user/0/com.example.fabioo/cache/CAP5809068874201212764.jpg'
                                                }
                                              ];
                                              // print(test[0][
                                              //     'bcbe03b0-5afe-1fe6-8981-9932c2573503']);
                                              // setState(() {
                                              //   syncStatus = true;
                                              // });
                                              // List<Future<dynamic>> loadTask = [
                                              //   Workmanager()
                                              //       .registerOneOffTask(
                                              //           "task1Id", "task1Name",
                                              //           inputData: {
                                              //         'inspectionId':
                                              //             '664ae92a4c770376074bf427',
                                              //         'inspectionFieldKey':
                                              //             'dependencyphotos',
                                              //         // 'inspectionFieldValue':
                                              //         //     '',
                                              //         'isList': true,
                                              //         'file':
                                              //             '/data/user/0/com.example.fabioo/cache/CAP5809068874201212769.jpg'
                                              //       }),
                                              //   Workmanager()
                                              //       .registerOneOffTask(
                                              //           "task2Id", "task2Name",
                                              //           inputData: {
                                              //         'inspectionId':
                                              //             '664ae92a4c770376074bf427',
                                              //         'inspectionFieldKey':
                                              //             'dependencyphotos',
                                              //         // 'inspectionFieldValue':
                                              //         //     '',
                                              //         'isList': true,
                                              //         'file':
                                              //             '/data/user/0/com.example.fabioo/cache/CAP5809068874201212769.jpg'
                                              //       })
                                              // ];
                                              // int total = loadTask.length;
                                              // int completed = 0;
                                              // Future.wait([
                                              //   for (var future in loadTask)
                                              //     future.whenComplete(() {
                                              //       completed++;
                                              //       Debug(
                                              //           "data_loading_progress",
                                              //           [completed, total]);
                                              //       //progress(completed, total);
                                              //     })
                                              // ]).then((value) {
                                              //   setState(() {
                                              //     syncStatus = false;
                                              //   });
                                              //   Get.defaultDialog(
                                              //       title: "Sync In-progress",
                                              //       middleText: "");
                                              //   Debug("sync_response", value);
                                              // }).onError((error, stackTrace) {
                                              //   Debug("sync_response",
                                              //       [error, stackTrace]);
                                              // });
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
                                                color: AppColors.edit
                                                    .withOpacity(0.2),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Sync",
                                                  style: TextConstants
                                                      .headingTextStyle5
                                                      .copyWith(
                                                    fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .shortestSide <
                                                            600
                                                        ? 0.011 * screenWidth
                                                        : 0.05 * screenWidth,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                    const SizedBox(width: 10),
                                    // InkWell(
                                    //   onTap: () {
                                    //     inspectionController
                                    //         .inspectionStatusUpdate(
                                    //             context,
                                    //             progressItem.sId,
                                    //             {"status": "Finalized"});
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
                                    //         "Finalize",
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
                                    // const SizedBox(width: 10),
                                    GestureDetector(
                                      onTap: () {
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
                                        DependenciesTypes().items = [];
                                        if (Constants.myLocalDB
                                            .containsKey('dependenciesType')) {
                                          for (var item in jsonDecode((Constants
                                              .myLocalDB
                                              .get('dependenciesType')))) {
                                            DependenciesTypes().items.add(
                                                DependenciesItems.fromJson(
                                                    item));
                                          }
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
                                              "Edit",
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
                                  ],
                                )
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
      );
    });
  }
}
