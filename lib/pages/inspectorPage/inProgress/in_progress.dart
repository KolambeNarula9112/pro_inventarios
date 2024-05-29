import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:deepcopy/deepcopy.dart';
import 'package:fabioo/api_path.dart';
import 'package:fabioo/clean_architecture/core/utils/bindings/string.dart';
import 'package:fabioo/clean_architecture/core/utils/case.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_remote_datasource.dart';
import 'package:fabioo/clean_architecture/core/utils/log.dart';
import 'package:fabioo/clean_architecture/features/media_upload/data/model/media_upload_model.dart';
import 'package:fabioo/clean_architecture/features/media_upload/utils/sync.dart';
import 'package:fabioo/clean_architecture/features/template/data/model/template_model.dart';
import 'package:fabioo/component/popupmenu/popup_menu_template.dart';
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
  List<String> syncButtonPress = [];
  List<Timer?> loadTimers = [];
  @override
  void dispose() {
    loadTimers.map((e) => e?.cancel()).toList();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return GetBuilder<InspectorController>(builder: (controller) {
      if (controller.tabIndex == 2) {
        if (controller.getTemplates == null ||
            controller.getTemplates!.isEmpty) {
          return const Center(
            child: Text('No data available'),
          );
        }

        return ListView.builder(
            shrinkWrap: true,
            itemCount: controller.getTemplates!.length,
            itemBuilder: (context, index) {
              TemplateModel template = controller.getTemplates![index];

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
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 0.01 * screenWidth,
                                  top: 0.01 * screenWidth,
                                ),
                                child: Text(
                                  // "${progressItem?.propertyId?.sId}",
                                  "dummy text",
                                  style:
                                      TextConstants.headingTextStyle4.copyWith(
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
                                showPopupMenuTemplate(
                                    context,
                                    (String type) =>
                                        Debug.info('$type ${template.id}'));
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
                              'dummy text 2',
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
                                            text: "dummy text 3 \n",
                                            style: TextConstants
                                                .headingTextStyle1
                                                .copyWith(
                                              fontSize: MediaQuery.of(context)
                                                          .size
                                                          .shortestSide <
                                                      600
                                                  ? 0.014 * screenWidth
                                                  : 0.05 * screenWidth,
                                            )),
                                        TextSpan(
                                            text: "dummy text 4 ",
                                            style: TextConstants
                                                .headingTextStyle1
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
                                  if (true)
                                    Row(
                                      children: [Text("fkgdjfgk")],
                                    ),
                                  if (true) // Widgets for odd indices
                                    Row(
                                      children: [Text("fkgdjfgk_jfghudfh")],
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
            });
      }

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
                                        // print(Constants.currentInspectionId);
                                        // Log.rl(Constants.currentInspectionId)
                                        //     .then((value) => print(value));
                                        //return;
                                        Constants.currentInspectionId =
                                            progressItem.sId ?? '';
                                        if (Constants
                                            .currentInspectionId.isNotEmpty) {
                                          Log.rl(Constants.currentInspectionId)
                                              .then((log) {
                                            String syncLog = log ?? '';

                                            if (syncLog.isNotEmpty) {
                                              // Get.defaultDialog(
                                              //     title: syncStatus
                                              //         .replaceAll('_', ' ')
                                              //         .toTitleCase(),
                                              //     content: Text(syncLog));
                                              Get.dialog(AlertDialog(
                                                title: Text(
                                                  syncLog,
                                                  style: const TextStyle(
                                                      fontSize: 14),
                                                ),
                                              ));
                                            } else {
                                              Get.dialog(const AlertDialog(
                                                title: Text("No Sync Running"),
                                              ));
                                            }
                                          });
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
                                    syncButtonPress.contains(progressItem.sId)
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
                                              Constants.currentInspectionId =
                                                  progressItem.sId ?? '';
                                              setState(() {
                                                syncButtonPress.add(Constants
                                                    .currentInspectionId);
                                              });
                                              if (Constants.currentInspectionId
                                                  .isNotEmpty) {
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

                                                Log.rs(Constants
                                                        .currentInspectionId)
                                                    .then((syncStatus) {
                                                  if (syncStatus !=
                                                          'sync_inprocess' &&
                                                      syncStatus != 'error') {
                                                    Sync.createFolderInAppDocDir(
                                                            Constants
                                                                .currentInspectionId)
                                                        .then(
                                                            (inspectionDirPath) {
                                                      Debug(
                                                          "media_directory_path",
                                                          inspectionDirPath);
                                                      /* clear inspection data and media files from local */
                                                      // Sync.clearInspection(
                                                      //     Constants
                                                      //         .currentInspectionId,
                                                      //     data: true);

                                                      Workmanager()
                                                          .registerOneOffTask(
                                                              Constants
                                                                  .currentInspectionId, // task id
                                                              Constants
                                                                  .currentInspectionId, // task name
                                                              inputData: {
                                                            'authToken':
                                                                authService
                                                                    .authToken
                                                                    .value,
                                                            'inspectionId':
                                                                Constants
                                                                    .currentInspectionId,
                                                            'inspectionData':
                                                                jsonEncode(Constants
                                                                    .myLocalDB
                                                                    .get(Constants
                                                                        .currentInspectionId))
                                                          }).then((value) {
                                                        Timer t = Timer(
                                                            const Duration(
                                                                seconds: 5),
                                                            () {
                                                          setState(() {
                                                            syncButtonPress
                                                                .remove(Constants
                                                                    .currentInspectionId);
                                                          });
                                                        });
                                                        loadTimers.add(t);
                                                      }).onError((error,
                                                              stackTrace) {
                                                        Debug(
                                                            "work_manager_error",
                                                            [
                                                              error,
                                                              stackTrace
                                                            ]);
                                                        setState(() {
                                                          syncButtonPress
                                                              .remove(Constants
                                                                  .currentInspectionId);
                                                        });
                                                      });
                                                    });
                                                  } else {
                                                    Get.dialog(
                                                        const AlertDialog(
                                                      title: Text(
                                                          "Sync in-progress"),
                                                    ));
                                                  }
                                                });
                                              } else {
                                                Get.dialog(const AlertDialog(
                                                  title: Text(
                                                      "Inspection id not found"),
                                                ));
                                              }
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
