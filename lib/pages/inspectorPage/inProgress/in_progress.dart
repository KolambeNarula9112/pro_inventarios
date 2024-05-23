import 'dart:convert';
import 'package:deepcopy/deepcopy.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/component/popupmenu/popupmenu.dart';
import 'package:fabioo/model/dependenciesModel/dependencies_types_model.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/pages/edit/edit_screen.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/pages/inspectorPage/inspection_controller.dart';
import 'package:uuid/uuid.dart';
import 'package:workmanager/workmanager.dart';

class InProgress extends StatefulWidget {
  const InProgress({super.key});

  @override
  State<InProgress> createState() => _InProgressState();
}

class _InProgressState extends State<InProgress> {
  final InspectorController inspectionController = Get.find();
  void recursiveTraverse(dynamic jsonObj,
      {int indent = 0, String keyId = '', String type = "createKey"}) {
    // Check if the current object is a Map

    if (jsonObj is Map) {
      final jsonObjCopy = Map<String, dynamic>.from(jsonObj);
      jsonObjCopy.forEach((key, value) {
        // Print the key with appropriate indentation
        Debug.info('${' ' * indent}$key:');

        String newKeyId = '';
        if (keyId.isNotEmpty) {
          newKeyId = '$key.$keyId';
        } else {
          newKeyId = key;
        }
        Debug("key_key_obj", newKeyId);
        // if (key == "dependencyphotos" && indent == 4 ||
        //     key == "dependencyphotos" && indent == 0) {
        //   //Debug("dep_dep_dep", [key, indent.toString()]);

        //   jsonObj.remove('dependencyphotos');
        // }
        // Recursively traverse the value
        if (type == 'createKey' &&
            jsonObj[key] is String &&
            jsonObj[key].toString().contains('cache')) {
          final uid = 'media-id-${const Uuid().v1()}';
          datakeys.add({uid: value});
          jsonObj[key] = uid;
          Debug("media_file_obj", jsonObj[key]);
        }
        // if (value is String && value.contains('cache'))
        //   Debug("cache_cache", value);

        // if (type == 'replaceUrl' &&
        //     value is String &&
        //     value.contains('media-id-') &&
        //     datakeys
        //         .where((element) => element.toString().contains(value))
        //         .isNotEmpty) {
        //   jsonObj[key] = datakeys[jsonObj[key]];
        // }
        if (type == 'replaceUrl' &&
            jsonObj[key] is String &&
            jsonObj[key].toString().contains('media-id-')) {
          //jsonObj[key] = datakeys[jsonObj[key]];
          final oneDataKey =
              datakeys.where((element) => jsonObj[key] == element.keys.first);
          //jsonObj["dependencyphotos"] = "one";
          Debug(
              "replaceUrl_obj", [jsonObj[key], oneDataKey.first[jsonObj[key]]]);
          jsonObj[key] = oneDataKey.first[jsonObj[key]];
          //Debug('replaceUrl', jsonObj[key]);
        }
        recursiveTraverse(value,
            indent: indent + 2,
            keyId: newKeyId,
            type: type == "createKey" ? "createKey" : "replaceUrl");
      });
    }
    // Check if the current object is a List
    else if (jsonObj is List) {
      // List<int> emptyElementList = [];
      for (var i = 0; i < jsonObj.length; i++) {
        // if (jsonObj[i].length == 0) {
        //   emptyElementList.add(i);
        //   Debug('test_test', jsonObj[i]);
        // }
        //Debug("key_key_loop", key);

        // Print the index with appropriate indentation
        Debug.info('${' ' * indent}[$i]:');
        // if (jsonObj[i] is String && jsonObj[i].contains('cache'))
        //   Debug("cache_cache", jsonObj[i]);

        //Recursively traverse the item
        if (type == 'createKey' &&
            jsonObj[i] is String &&
            jsonObj[i].toString().contains('cache')) {
          final uid = 'media-id-${const Uuid().v1()}';
          datakeys.add({uid: jsonObj[i]});
          jsonObj[i] = uid;
          Debug("media_file_loop", jsonObj[i]);
        }
        // if (type == 'replaceUrl' &&
        //     jsonObj[i] is String &&
        //     jsonObj[i].toString().contains('media-id-') &&
        //     datakeys
        //         .where((element) =>
        //             element.toString().contains(jsonObj[i].toString()))
        //         .isNotEmpty) {
        //   jsonObj[i] = datakeys[jsonObj[i]];
        // }

        if (type == 'replaceUrl' &&
            jsonObj[i] is String &&
            jsonObj[i].toString().contains('media-id-')) {
          //jsonObj[i] = datakeys[jsonObj[i]];
          final oneDataKey =
              datakeys.where((element) => jsonObj[i] == element.keys.first);

          Debug("replaceUrl", [jsonObj[i], oneDataKey.first[jsonObj[i]]]);
          jsonObj[i] = oneDataKey.first[jsonObj[i]];
        }
        recursiveTraverse(jsonObj[i],
            indent: indent + 2,
            keyId: keyId,
            type: type == "createKey" ? "createKey" : "replaceUrl");
      }
      // for (var i = 0; i < emptyElementList.length; i++) {
      //   jsonObj.removeAt(emptyElementList[i] - i);
      // }
    } else {
      // Print the value with appropriate indentation
      Debug.info('${' ' * indent}$jsonObj');
    }
  }

  List<Map<String, String>> datakeys = [];
  Map<dynamic, dynamic> dataCopy = {};
  static const nestedJson = {
    'name': 'John',
    'dependencyphotos': [
      '/data/user/0/com.example.fabioo/cache/CAP2259082323676972051.jpg',
      '/data/user/0/com.example.fabioo/cache/CAP5809068874201212762.jpg'
    ],
    'dependency': [
      {
        'dependencyphotos':
            '/data/user/0/com.example.fabioo/cache/CAP2259082323676972053.jpg'
      },
      {
        'dependencyphotos':
            '/data/user/0/com.example.fabioo/cache/CAP5809068874201212764.jpg'
      }
    ],
    'age': 30,
    'address': {
      'street': '123 Main St',
      'city': 'Anytown',
      'country': {'name': 'USA', 'code': 'US'}
    },
    'phones': [
      {'type': 'home', 'number': '555-555-5555'},
      {'type': 'work', 'number': '555-555-5556'}
    ]
  };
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
                                              datakeys = [];
                                              dataCopy = nestedJson.deepcopy();
                                              recursiveTraverse(dataCopy);
                                              Debug("after_key_replace",
                                                  jsonEncode(dataCopy));
                                              recursiveTraverse(dataCopy,
                                                  type: "replaceUrl");
                                              Debug("back_back",
                                                  jsonEncode(dataCopy));
                                              // recursiveTraverse(dataCopy);
                                              // Debug.info(jsonEncode(dataCopy));
                                              // recursiveTraverse(dataCopy);
                                              // Debug.info(jsonEncode(dataCopy));

                                              Debug("data_keys", datakeys);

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
                                    InkWell(
                                      onTap: () {
                                        inspectionController
                                            .inspectionStatusUpdate(
                                                context,
                                                progressItem.sId,
                                                {"status": "Finalized"});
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
                                            "Finalize",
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
