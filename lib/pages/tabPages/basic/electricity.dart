import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/screen_size.dart';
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
    Debug("Screen_Size", [screenWidth, screenHeight]);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 0.01 * screenWidth),
                child: const Row(
                  children: [
                    Expanded(
                        flex: 2,
                        child: Text(
                          "Reading 1",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        )),
                     SizedBox(width: 100),
                    Expanded(
                        flex: 2,
                        child: Text("Reading 2",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ))),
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
                            onTap: () {
                              fullScreenKeyboard(
                                  context, reading1Controller.text, (text) {
                                reading1Controller.text = text;
                                info.reading1 = text;
                                //Constants.inspection.basicInformation ?? [];
                                bool found = false;
                                for (BasicInformation item
                                    in Constants.inspection.basicInformation ??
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
                    const SizedBox(width: 100),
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
                            onTap: () {
                              fullScreenKeyboard(
                                  context, reading2Controller.text, (text) {
                                reading2Controller.text = text;
                                info.reading2 = text;
                                //Constants.inspection.basicInformation ?? [];
                                bool found = false;
                                for (BasicInformation item
                                    in Constants.inspection.basicInformation ??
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
                                debugPrint(
                                    '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                              });
                            },
                            controller: reading2Controller,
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
                            child: Container(
                              height: 20,
                              width: 20,
                              child: Checkbox(
                                value: notAbleToAccess,
                                onChanged: (value) => setState(() {
                                  notAbleToAccess = value!;
                                  info.noTableToAccess = notAbleToAccess;
                                  //Constants.inspection.basicInformation ?? [];
                                  bool found = false;
                                  for (BasicInformation item in Constants
                                          .inspection.basicInformation ??
                                      []) {
                                    if (item.metertype == 'Electricity') {
                                      item.noTableToAccess = notAbleToAccess;
                                      found = true;
                                    }
                                  }
                                  if (!found) {
                                    Constants.inspection.basicInformation
                                        ?.add(info);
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
                              padding:
                                  const EdgeInsets.only(left: 5),
                              child: TextFormField(

                                showCursor: true,
                                readOnly: true,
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
                                  contentPadding: const EdgeInsets.symmetric(vertical: 2),
                                  isDense: true, // Makes the TextField more compact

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
                padding: const EdgeInsets.only(left: 15),
                child: SizedBox(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.700 * screenWidth
                      : 0.05 * screenWidth,
                  child: const CameraModule(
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
