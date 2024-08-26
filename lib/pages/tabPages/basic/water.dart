import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/theme/color.dart';
import '../../../clean_architecture/core/utils/debugger.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';
import '../../../clean_architecture/core/utils/screen_size.dart';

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
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child:  Row(
                children: [
                   Expanded(
                    flex: 2,
                    child: Text(
                      "Reading 1".trr,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 40,
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      "ID of Equipment".trr,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      width: getSize(context, 0.22, 0.22, screenWidth),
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
                            fullScreenKeyboard(context, reading1Controller.text,
                                (text) {
                              reading1Controller.text = text;
                              info.reading1 = text;

                              Constants.inspection.basicInformation ?? [];
                              bool found = false;
                              for (BasicInformation item
                                  in Constants.inspection.basicInformation ??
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
                            hintText: 'Write Reading'.trr,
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
                  const SizedBox(width: 40),
                  Expanded(
                    flex: 2,
                    child: Container(
                      width: getSize(context, 0.22, 0.22, screenWidth),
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
                            fullScreenKeyboard(context, reading2Controller.text,
                                (text) {
                              reading2Controller.text = text;
                              info.reading2 = text;

                              Constants.inspection.basicInformation ?? [];
                              bool found = false;
                              for (BasicInformation item
                                  in Constants.inspection.basicInformation ??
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
                            hintText: 'ID of Equipment'.trr,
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
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: Row(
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
                      child: SizedBox(
                        height: 20,
                        width: 20,
                        child: Transform.scale(
                          scale: 0.7,
                          alignment: Alignment.centerLeft,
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
                                Constants.inspection.basicInformation
                                    ?.add(info);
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
                  ),
                  Text(
                    "I was not able to access the equipment".trr,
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
            ),
            const SizedBox(
              height: 15,
            ),
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Container(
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
                              controller: descriptionsController,
                              keyboardType: TextInputType.multiline,
                              maxLines: 4,
                              minLines: 1,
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
                                contentPadding:
                                const EdgeInsets.symmetric(vertical: 2),
                                isDense: true,
                                hintText: 'Observation'.trr,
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: SizedBox(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.700 * screenWidth
                    : 0.05 * screenWidth,
                child: const SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: CameraModule(
                    tabName: 'Basics',
                    sideTabName: 'Water',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
