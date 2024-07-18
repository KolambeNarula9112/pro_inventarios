import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/theme/color.dart';

import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';

class Electricity extends StatefulWidget {
  final String id;
  const Electricity({super.key, required this.id});

  @override
  State<Electricity> createState() => _ElectricityState();
}

class _ElectricityState extends State<Electricity> {
  TextEditingController reading1Controller = TextEditingController();
  TextEditingController reading2Controller = TextEditingController();
  TextEditingController descriptionsController = TextEditingController();

  bool notAbleToAccess = false;
  bool found = false;
  BasicInformation info = BasicInformation();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    debugPrint(
        'changeData: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
    if (Constants.inspection.basicInformation != null) {
      for (BasicInformation ele
          in (Constants.inspection.basicInformation ?? [])) {
        if (ele.metertype == 'Electricity') {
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
      info.metertype = 'Electricity';
    }
  }

  @override
  void dispose() {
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
                        "Reading 2",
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
                            padding: const EdgeInsets.only(left: 5),
                            child: TextFormField(
                              showCursor: true,
                              readOnly: true,
                              onTap: () {
                                fullScreenKeyboard(
                                    context, reading1Controller.text, (text) {
                                  reading1Controller.text = text;
                                  info.reading1 = text;
                                  //Constants.inspection.basicInformation ?? [];
                                  bool found = false;
                                  for (BasicInformation item in Constants
                                          .inspection.basicInformation ??
                                      []) {
                                    if (item.metertype == 'Electricity') {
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
                                  debugPrint(
                                      '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                });
                              },
                              controller: reading1Controller,
                              //onChanged: (s) {
                              // info.reading1 = s;
                              // //Constants.inspection.basicInformation ?? [];
                              // bool found = false;
                              // for (BasicInformation item
                              //     in Constants.inspection.basicInformation ??
                              //         []) {
                              //   if (item.metertype == 'Electricity') {
                              //     item.reading1 = s;
                              //     found = true;
                              //   }
                              // }
                              // if (!found) {
                              //   Constants.inspection.basicInformation
                              //       ?.add(info);
                              // }
                              // Constants.myLocalDB.put(
                              //     Constants.currentInspectionId,
                              //     (Constants.inspection.toJson()));
                              // debugPrint(
                              //     '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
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
                  const SizedBox(
                    width: 40,
                  ),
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
                            padding: const EdgeInsets.only(left: 5),
                            child: TextFormField(
                              showCursor: true,
                              readOnly: true,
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
                                    if (item.metertype == 'Electricity') {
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
                              controller: reading2Controller,
                              onChanged: (s) {},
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
                              if (item.metertype == 'Electricity') {
                                item.noTableToAccess = notAbleToAccess;
                                found = true;
                              }
                            }
                            if (!found) {
                              Constants.inspection.basicInformation?.add(info);
                            }
                            Debug("electricity_desc", [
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
                              bottom: 3,
                            ),
                            child: TextFormField(
                              showCursor: true,
                              readOnly: true,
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
                                    if (item.metertype == 'Electricity') {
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
                              controller: descriptionsController,
                              // onChanged: (s) {
                              //
                              // },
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
                child: Container(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.700 * screenWidth
                      : 0.05 * screenWidth,
                  child: CameraModule(
                    tabName: 'Basics',
                    sideTabName: 'Electricity',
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
