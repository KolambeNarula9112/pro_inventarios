import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/pages/tabPages/basic/updated_basic_information_data.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/theme/color.dart';

import '../../../clean_architecture/core/utils/debugger.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';

class Water extends StatefulWidget {
  final String id;
  const Water({super.key, required this.id});

  @override
  State<Water> createState() => _WaterState();
}

class _WaterState extends State<Water> {
  TextEditingController reading1Controller = TextEditingController();
  TextEditingController reading2Controller = TextEditingController();
  TextEditingController descriptionsController = TextEditingController();

  BasicInformation info = BasicInformation();
  bool found = false;
  bool notAbleToAccess = false;
  @override
  void initState() {
    super.initState();

    if (Constants.inspection.basicInformation != null) {
      for (BasicInformation ele
          in (Constants.inspection.basicInformation ?? [])) {
        if (ele.metertype == 'Water') {
          reading1Controller.text = ele.reading1 ?? '';
          reading2Controller.text = ele.reading2 ?? '';
          descriptionsController.text = ele.description ?? '';
          notAbleToAccess = ele.noTableToAccess ?? false;
          info = ele;
          found = true;
          break;
        }
      }
    }
    if (!found) {
      info.metertype = 'Water';
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    reading1Controller.dispose();
    reading2Controller.dispose();
    descriptionsController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Column(
            children: [
              const Row(
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: 15,
                        ),
                        child: Text(
                          "Reading 1",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 200,
                  ),
                  Column(
                    children: [
                      Text(
                        "ID of Equipment",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 15,
                        ),
                        child: Container(
                          width: 200,
                          height: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              3,
                            ),
                            border: Border.all(
                              color: AppColors.divider,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 5, bottom: 8),
                            child: TextFormField(
                              showCursor: true,
                              readOnly: true,
                              controller: reading1Controller,
                              onTap: () {
                                fullScreenKeyboard(
                                    context, reading1Controller.text, (text) {
                                  reading1Controller.text = text;
                                  info.reading1 = text;

                                  Constants.inspection.basicInformation ?? [];
                                  bool found = false;
                                  for (BasicInformation item in Constants
                                          .inspection.basicInformation ??
                                      []) {
                                    if (item.metertype == 'Water') {
                                      item.reading1 = text;
                                      found = true;
                                    }
                                  }
                                  if (!found) {
                                    Constants.inspection.basicInformation
                                        ?.add(info);
                                  }
                                  Constants.myLocalDB.put(
                                      Constants.currentInspectionId,
                                      (Constants.inspection.toJson()));
                                });
                              },
                              decoration: InputDecoration(
                                hintText: 'Write Reading',
                                hintStyle: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.text.withOpacity(
                                    0.3,
                                  ),
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 40),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 15,
                        ),
                        child: Container(
                          width: 200,
                          height: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              3,
                            ),
                            border: Border.all(
                              color: AppColors.divider,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 5, bottom: 8),
                            child: TextFormField(
                              showCursor: true,
                              readOnly: true,
                              controller: reading2Controller,
                              onTap: () {
                                fullScreenKeyboard(
                                    context, reading2Controller.text, (text) {
                                  reading2Controller.text = text;
                                  info.reading2 = text;

                                  Constants.inspection.basicInformation ?? [];
                                  bool found = false;
                                  for (BasicInformation item in Constants
                                          .inspection.basicInformation ??
                                      []) {
                                    if (item.metertype == 'Water') {
                                      item.reading2 = text;
                                      found = true;
                                    }
                                  }
                                  if (!found) {
                                    Constants.inspection.basicInformation
                                        ?.add(info);
                                  }
                                  Constants.myLocalDB.put(
                                      Constants.currentInspectionId,
                                      (Constants.inspection.toJson()));
                                });
                              },
                              // onChanged: (s) {
                              //   info.reading2 = s;
                              //   Constants.inspection.basicInformation ?? [];
                              //   bool found = false;
                              //   for (BasicInformation item
                              //       in Constants.inspection.basicInformation ??
                              //           []) {
                              //     if (item.metertype == 'Water') {
                              //       item.reading2 = s;
                              //       found = true;
                              //     }
                              //   }
                              //   if (!found) {
                              //     Constants.inspection.basicInformation
                              //         ?.add(info);
                              //   }
                              //   Constants.myLocalDB.put(
                              //       Constants.currentInspectionId,
                              //       (Constants.inspection.toJson()));
                              //   debugPrint(
                              //       '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                              // debugPrint('!@# 0');
                              // if(Constants.inspection.basicInformation != null){
                              //   debugPrint('!@# 1');
                              //
                              //   for(int i=0; i<(Constants.inspection.basicInformation ?? []).length; i++){
                              //     if(Constants.inspection.basicInformation?[i].metertype == 'Electricity'){
                              //       Constants.inspection.basicInformation?[i].reading1 = s;
                              //     } else {
                              //
                              //       info.metertype = 'Electricity';
                              //       info.reading1 = s;
                              //       Constants.inspection.basicInformation?.add(info);
                              //       Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                              //     }
                              //     debugPrint('Basic inspection: ${Constants.inspection.basicInformation}');
                              //     Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                              //     debugPrint('inspection 12: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                              //   }
                              //
                              // }
                              // else{
                              //   debugPrint('!@# -1');
                              //
                              //   Constants.inspection.basicInformation = [];
                              //   BasicInformation info = BasicInformation();
                              //   info.metertype = 'Electricity';
                              //   info.reading1 = s;
                              //   Constants.inspection.basicInformation?.add(info);
                              //   Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                              //   debugPrint('inspection: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                              // }

                              // basicinformation.reading1 = s;
                              // basicInfooo.addAll({'reading1': reading1Controller.text});
                              //
                              // List items = Constants.myLocalDB.get('basicinformation');
                              // bool found = false;
                              // for(var item in items) {
                              //   if(item['metertype'] == 'Electricity') {
                              //     int index = items.indexOf(item);
                              //     Constants.myLocalDB.get('basicinformation')[index]['reading1'] = s;
                              //     found = true;
                              //     break;
                              //   }
                              // }
                              // if(!found) {
                              //   Constants.myLocalDB.get('basicinformation').add(basicInfooo);
                              // }
                              // debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
                              // if (basicInfo.updatedFascade == null){
                              //   basicInfo.setUpdatedFascade(Basicinformation(
                              //     metertype: 'Fascade',
                              //     description: s,
                              //   ));
                              // }else {
                              //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
                              // }
                              //},
                              decoration: InputDecoration(
                                hintText: 'ID of Equipment ',
                                hintStyle: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.text.withOpacity(
                                    0.3,
                                  ),
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              Row(
                children: [
                  Flexible(
                    child: Theme(
                      data: ThemeData(
                        checkboxTheme: const CheckboxThemeData(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: AppColors.text,
                            ),
                          ),
                        ),
                      ),
                      child: Transform.scale(
                        scale: 0.7,
                        child: Checkbox(
                          value: notAbleToAccess,
                          onChanged: (value) => setState(() {
                            notAbleToAccess = value!;
                            info.noTableToAccess = notAbleToAccess;
                            //Constants.inspection.basicInformation ?? [];
                            bool found = false;
                            for (BasicInformation item
                                in Constants.inspection.basicInformation ??
                                    []) {
                              if (item.metertype == 'Water') {
                                item.noTableToAccess = notAbleToAccess;
                                found = true;
                              }
                            }
                            if (!found) {
                              Constants.inspection.basicInformation?.add(info);
                            }
                            Debug("water_desc", [
                              Constants.currentInspectionId,
                              found,
                              Constants.inspection.toJson()
                            ]);
                            Constants.myLocalDB.put(
                                Constants.currentInspectionId,
                                (Constants.inspection.toJson()));
                            Debug.info(
                                '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                          }),
                        ),
                      ),
                    ),
                  ),
                  Text(
                    "I was not able to access the equipment",
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text.withOpacity(
                        0.5,
                      ),
                    ),
                  )
                ],
              ),

              //
              // Row(
              //   children: [
              //     Column(
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(left: 15, top: 7),
              //           child: Container(
              //             width: 10,
              //             height: 10,
              //             decoration: BoxDecoration(
              //               shape: BoxShape.circle,
              //               border: Border.all(
              //                 color: AppColors.divider,
              //                 width: 1.5,
              //               ),
              //             ),
              //             child: const CircleAvatar(
              //               backgroundColor: AppColors.container,
              //               radius: 5,
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //     Column(
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(
              //             left: 5,
              //             top: 6,
              //           ),
              //           child: Text(
              //             "I was not able to access the equipment",
              //             style: TextStyle(
              //               fontSize: 9,
              //               fontWeight: FontWeight.w400,
              //               color: AppColors.text.withOpacity(
              //                 0.5,
              //               ),
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ],
              // ),
              //
              const SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 15,
                        ),
                        child: Container(
                          width: 455,
                          height: 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              3,
                            ),
                            border: Border.all(
                              color: AppColors.divider,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 5,
                              bottom: 12,
                            ),
                            child: TextFormField(
                              showCursor: true,
                              readOnly: true,
                              controller: descriptionsController,
                              onTap: () {
                                fullScreenKeyboard(
                                    context, descriptionsController.text,
                                    (text) {
                                  descriptionsController.text = text;

                                  info.description = text;
                                  Constants.inspection.basicInformation ?? [];
                                  bool found = false;
                                  for (BasicInformation item in Constants
                                          .inspection.basicInformation ??
                                      []) {
                                    if (item.metertype == 'Water') {
                                      item.description = text;
                                      found = true;
                                    }
                                  }
                                  if (!found) {
                                    Constants.inspection.basicInformation
                                        ?.add(info);
                                  }
                                  Constants.myLocalDB.put(
                                      Constants.currentInspectionId,
                                      (Constants.inspection.toJson()));
                                });
                              },
                              decoration: InputDecoration(
                                hintText: 'Observation',
                                hintStyle: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.text.withOpacity(
                                    0.3,
                                  ),
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: SizedBox(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.700 * screenWidth
                      : 0.05 * screenWidth,
                  child: const CameraModule(
                    tabName: 'Basics',
                    sideTabName: 'Water',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
