import 'dart:convert';

import 'package:fabioo/model/dependenciesModel/characteristics_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/dependencies/areas/characteristics_additional_details.dart';
import 'package:fabioo/widgets/dependencies/areas/characteristics_additional_details_kv.dart';
import 'package:fabioo/widgets/dependencies/areas/common_characteristics_additional_details.dart';
import 'package:fabioo/widgets/screen_navigation.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../clean_architecture/features/characteristics_master/presentation/controllers/characteristics_master.dart';
import '../../../model/inspectionModel/dependencies.dart';

class AddCharacteristics extends StatefulWidget {
  final String dependencyName, areaName;
  final int dependencyCurrentIndex, areaCurrentIndex;
  final Function callBack;
  const AddCharacteristics(
      {super.key,
      required this.dependencyName,
      required this.areaName,
      required this.dependencyCurrentIndex,
      required this.areaCurrentIndex,
      required this.callBack});

  @override
  State<AddCharacteristics> createState() => _AddCharacteristicsState();
}

class _AddCharacteristicsState extends State<AddCharacteristics> {
  TextEditingController nameController = TextEditingController();
  int itemCount = 0;
  int totalItems = 0;

  int itemCountCc = 0;
  int totalItemsCc = 0;

  final CharacteristicsMasterController charMasterController = Get.find();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // for (var e in CharacteristicsModel().characteristics) {
    //   if (e.dependencyName == widget.dependencyName &&
    //       e.areaName == widget.areaName &&
    //       e.inspectionId == Constants.currentInspectionId) {
    //     totalItems++;
    //   }
    // }
    totalItems = charMasterController.charMaster.length;
    return AlertDialog(
      surfaceTintColor: Colors.white,
      scrollable: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Characteristics Details',
            style: TextConstants.bodyTextStyle4.copyWith(fontSize: 18),
          ),
          InkWell(
              onTap: () {
                showDialog(
                    context: context,
                    builder: (context) {
                      return CharacteristicsAdditionalDetailsKv(
                          dependencyCurrentIndex: widget.dependencyCurrentIndex,
                          areaCurrentIndex: widget.areaCurrentIndex,
                          callBack: widget.callBack);

                      // return Padding(
                      //   padding: EdgeInsets.only(
                      //       bottom: MediaQuery.of(context).viewInsets.bottom),
                      //   child: AlertDialog(
                      //       content: SingleChildScrollView(
                      //     child: Column(
                      //       children: [
                      //         TextFormField(
                      //             decoration:
                      //                 InputDecoration(hintText: "KeyKey")),
                      //         TextFormField(
                      //             decoration:
                      //                 InputDecoration(hintText: "ValueValue"))
                      //       ],
                      //     ),
                      //   )),
                      // );
                    });
              },
              child: Icon(
                Icons.add_circle_outline,
                color: Colors.blue[800],
              ))
        ],
      ),
      content: SizedBox(
        width: 0.75 * MediaQuery.of(context).size.width,
        child: charMasterController.charMaster.isNotEmpty
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ...(charMasterController.charMaster.map((e) {
                    int indexOfCharacteristics =
                        charMasterController.charMaster.indexOf(e);
                    // if (e.dependencyName == widget.dependencyName &&
                    //     e.areaName == widget.areaName &&
                    //     e.inspectionId == Constants.currentInspectionId) {
                    itemCount++;
                    return Column(
                      children: [
                        InkWell(
                          onTap: () {
                            showDialog(
                                context: context,
                                builder: (context) {
                                  return CharacteristicsAdditionalDetails(
                                      indexOfCharacteristics:
                                          indexOfCharacteristics,
                                      dependencyCurrentIndex:
                                          widget.dependencyCurrentIndex,
                                      areaCurrentIndex: widget.areaCurrentIndex,
                                      callBack: widget.callBack);
                                });
                          },
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  e.name ?? '',
                                  style: setTextStyle(15, FontWeight.w600),
                                ),
                              ),
                              const Icon(Icons.keyboard_arrow_right_rounded)
                            ],
                          ),
                        ),

                        const Divider(
                          color: Color.fromRGBO(35, 35, 35, 0.3),
                        ),
                        // if(indexOfCharacteristics != CharacteristicsModel().characteristics.length-1)
                      ],
                    );
                    // } else {
                    //   return const SizedBox.shrink();
                    // }
                  }).toList()),
                  ...(Constants.commonChar.map((e) {
                    int indexOfCommonChar = Constants.commonChar.indexOf(e);
                    itemCountCc++;
                    return Column(children: [
                      InkWell(
                        onTap: () {
                          showDialog(
                              context: context,
                              builder: (context) {
                                return CommonCharacteristicsAdditionalDetails(
                                    indexOfCharacteristics: indexOfCommonChar,
                                    dependencyCurrentIndex:
                                        widget.dependencyCurrentIndex,
                                    areaCurrentIndex: widget.areaCurrentIndex,
                                    callBack: widget.callBack);
                              });
                        },
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                e.name ?? '',
                                style: setTextStyle(15, FontWeight.w600),
                              ),
                            ),
                            const Icon(Icons.keyboard_arrow_right_rounded)
                          ],
                        ),
                      ),
                      if (itemCountCc != totalItemsCc)
                        const Divider(
                          color: Color.fromRGBO(35, 35, 35, 0.3),
                        ),
                    ]);
                  }).toList())
                ],
              )
            : Text(
                'Add characteristics',
                style: setTextStyle(15, FontWeight.w400),
              ),
      ),
      actions: [
        GestureDetector(
            onTap: () {
              popScreen(context);
            },
            child: const SizedBox()
            // Text(
            //   'Cancel',
            //   style: setTextStyle(15, FontWeight.w400),
            // ),
            ),
        const SizedBox(width: 10),
        GestureDetector(
            onTap: () {
              showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                        scrollable: true,
                        surfaceTintColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        content: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Enter characteristics name',
                              style: setTextStyle(14, FontWeight.w500),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: 260,
                              child: TextFormField(
                                controller: nameController,
                                cursorColor: Colors.black,
                                decoration: InputDecoration(
                                  hintText: 'Enter',
                                  hintStyle: setTextStyle(
                                    16,
                                    FontWeight.w400,
                                    Colors.black.withOpacity(0.3),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide: const BorderSide(
                                          width: 0.5,
                                          color: Color.fromRGBO(
                                              166, 166, 166, 1))),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide: const BorderSide(
                                          width: 0.5,
                                          color: Color.fromRGBO(
                                              166, 166, 166, 1))),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: GestureDetector(
                                onTap: () {
                                  CharacteristicsModel()
                                      .characteristics
                                      .add(CharacteristicsItem.fromJson({
                                        'characteristicsName':
                                            nameController.text,
                                        'inspectionId':
                                            Constants.currentInspectionId,
                                        'dependencyName': widget.dependencyName,
                                        'areaName': widget.areaName,
                                        'characteristicsDetails': []
                                      }));
                                  setState(() {});
                                  debugPrint(
                                      'characteristics ${jsonEncode(CharacteristicsModel().characteristics)}');
                                  popScreen(context);
                                },
                                child: Text(
                                  'Save',
                                  style: setTextStyle(
                                      15, FontWeight.w700, AppColors.primary),
                                ),
                              ),
                            )
                          ],
                        ),
                      )).whenComplete(() {
                nameController.clear();
              });
            },
            child: SizedBox()
            // Text(
            //   'Create New',
            //   style: setTextStyle(15, FontWeight.w700, AppColors.primary),
            // ),
            ),
      ],
    );
  }
}
